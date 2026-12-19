{
  "title": "数据准备-使用python-boto3包批量下载NASA的NEX-GDDP-CMIP6数据",
  "date": "2025-08-07",
  "draft": false,
  "math": true,
  "obsidian_published": true
}

**场景描述**：使用python1的boto3包自定义批量下载NASA Earth Exchange Global Daily Downscaled Projections (NEX-GDDP-CMIP6)数据（主要是ssp各种情景），在我这个推文案例中，时间分辨率：daily；空间分辨率：0.25°。下载代码附在最后

各个模型可用性及其可用变量如图：
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202504232215306.png)
**按**：不同颜色代表数据的可用性，绿色代表所有情景可用，黄色代表部分，红色代表无数据

## NEX-GDDP-CMIP6简介
全称为：NASA Earth Exchange Global Daily Downscaled Projections (NEX-GDDP-CMIP6)，这个数据存储在亚马逊的S3存储桶

简介直接贴图，如下图，这里是[NEX-GDDP-CMIP6网页链接](https://registry.opendata.aws/nex-gddp-cmip6/)
![Clip_2025-04-23_22-24-23.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202504232224309.png)

这里是[数据技术文档链接](https://www.nccs.nasa.gov/sites/default/files/NEX-GDDP-CMIP6-Tech_Note_4.pdf#page=1.18)，需要用这个数据的朋友强烈推荐仔细看一下这个技术文档

下面贴的是来自技术文档中，关于这个数据变量解释的图，其他的查询技术文档吧
![Clip_2025-02-06_15-58-07.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202504232227081.png)

## 准备conda环境
轻度使用python的朋友，这部分可以跳过不看。我在分享这个代码前，把代码copy到一台没有准备任何包的电脑上，新建了一个conda环境，在新建的conda环境下运行代码的。
**按**：这样是确保分享的代码，copy到其他电脑上能运行成功，如果按照这个教程运行报错了，建议排查一下是不是本地环境的问题

### 创建conda环境过程中的一个报错
我使用`conda create -n temp_env python=3.11.7`遇到报错如下
![Clip_2025-04-22_23-15-49.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202504222315003.png)

这个报错的解决方法是
1. 根据报错提示，定位到python-3.11.7-he1021f5_0文件夹，并删除这个文件夹
	![Clip_2025-04-22_22-45-49.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202504222327657.png)

2. `conda clean --all`  清除所有的conda缓存
3. `conda install python=3.11.7` 重新安装python
4. `conda create -n temp_env python=3.11.7` 创建conda环境 temp_env

**按**：以后遇到类似的报错，都可以尝试一下用这个解决方案

综上，我运行下文中的代码，是在新建的一个没有安装任何包的temp_env环境下执行的
### 在vs中使用刚刚创建的temp_env环境
不赘述了，右下角点击python版本图标，vs一般都能自动检测到刚刚创建的环境，如果检测不到，点击到刚刚创建的环境下的目录下的Python.exe程序即可
![Clip_2025-04-22_22-50-44.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202504222328647.png)

## 准备相关的python包
激活conda环境后（如果有的话），需要安装包：boto3

`conda install boto3`命令安装即可

## 下载代码
直接贴后面了，应该copy后就能直接运行，评论区欢迎反馈

这个数据实际上亚马逊是提供了AWS CLI（命令行界面）命令可以直接查看数据，下载数据的，我第一次折腾这个数据的时候用的就是这个命令下载的，但是我现在有点记不清当初提前安装了什么包，工具之类的（当时也该记录一下的）

我的work pc上，是可以直接在cmd界面运行下面的命令的，我写推文的这台个人pc，在cmd界面运行这个命令没有work，后面有python批量下载代码后，也不太需要借助命令行下载，就这样了吧，朋友们可以直接跳过，熟悉的朋友可以评论区科普一下hh

![Clip_2025-04-23_22-45-12.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202504232245910.png)
**按**：命令行界面可以直接查看这个模型下，可用的情景，这样会方便检索一点，不过也无伤大雅吧
**再按**：本来要更新ESFG-CMIP6的下载代码，但是那个网站最近访问不了，估计得过段时间了（我关注的是ssp的各种情况）


python下载代码

``` python
import boto3
import botocore
import os
import concurrent.futures
import re
from tqdm import tqdm

#代码主力是ai辅助写的，并润色了一下，代码中间的有些默认注释我也就没有删除掉了
#建议下载数据前先看一下数据的说明文档，了解数据的结构和变量的含义
#尤其注意代码的variant = 'r1i1p1f1'（122行），不同模型的variant可能不同，数据说明文档中明确说明了各个模型数据的Variant情况，所以这行代码需要根据模型的variant进行修改
# r1i1p1f1代表的是这个根据不同实验设置，得到的模型数据，比如初始化方法不同，模型参数不同等（这句话是我猜的，也不是很懂）

MODEL = 'EC-Earth3'  # 模型名称,可以改为自己需要的模型名称
SCENARIOS = ['historical',  'ssp245',  'ssp585'] # 情景名称，可以选择使用
# 可用变量: 'hurs', 'rsds', 'huss', 'sfcWind', 'tasmax', 'tasmin', 'rlds'  关于变量的解释，以及可用性，详见链接
# https://www.nccs.nasa.gov/sites/default/files/NEX-GDDP-CMIP6-Tech_Note_4.pdf#page=1.18

VARIABLES = ['hurs','pr','sfcWind','tas'] # 变量名称，可以选择使用
OUTPUT_DIR = r"E:\CMIP6_NASA_Original" # 输出目录，修改为你想要保存的路径，在这里直接新建一个文件夹就行了，代码会自动创建这个目录
STRIP_VARIANT = True #这个开关，控制保存原始的目录结构，False会保存原始的目录结构（我觉得没有必要）

WORKERS = 1 #这个参数用于控制同时下载文件的数量，网络条件一般的情况下，5个左右比较足够了

# Historical情景的年份范围（格式：'开始年份-结束年份'）
HISTORICAL_YEARS = '1999-2014' 

# SSP情景的年份范围，我这里就设置了三个时期，自己根据需要改吧
SSP_NEARTERM = '2015-2019'

SSP_MIDCENTURY = '2040-2060'

SSP_ENDCENTURY = '2080-2100'

# ==================================如果只下载数据，以下的代码，除了variant = 'r1i1p1f1'需要视情况调整，其他的基本都不需要改了

def list_s3_objects(bucket, prefix):
    """列出S3存储桶中的对象"""
    s3 = boto3.client('s3', config=boto3.session.Config(signature_version=botocore.UNSIGNED))
    result = []
    
    # 初始化分页标记
    continuation_token = None
    while True:
        # 构建列表参数
        list_kwargs = {
            'Bucket': bucket,
            'Prefix': prefix,
            'MaxKeys': 1000
        }
        
        # 添加分页标记如果存在
        if continuation_token:
            list_kwargs['ContinuationToken'] = continuation_token
            
        # 获取对象列表
        response = s3.list_objects_v2(**list_kwargs)
        
        # 处理结果
        if 'Contents' in response:
            result.extend([obj['Key'] for obj in response['Contents']])
            
        # 检查是否有更多结果
        if not response.get('IsTruncated'):
            break
        
        # 获取下一页的标记
        continuation_token = response.get('NextContinuationToken')
    
    return result

def filter_files_by_year_with_version_priority(file_keys, start_year, end_year):
    """根据年份筛选文件，并优先选择有版本号的文件"""
    filtered_files = []
    # 创建一个字典来存储每个基础文件名对应的所有版本
    file_versions = {}
    
    # 匹配年份的正则表达式
    year_pattern = re.compile(r'_(?:gr\d+_|gn_)?(\d{4})(?:_v\d+\.\d+)?(?:\d{4})?\.nc')
    # 匹配版本号的正则表达式
    version_pattern = re.compile(r'_v(\d+\.\d+)\.nc$')
    
    for key in file_keys:
        year_match = year_pattern.search(key)
        if year_match:
            year = int(year_match.group(1))
            if start_year <= year <= end_year:
                # 提取文件的基础名（不包含版本号）
                base_name = re.sub(r'_v\d+\.\d+\.nc$', '.nc', key)
                
                # 检查是否有版本号
                version_match = version_pattern.search(key)
                has_version = version_match is not None
                
                # 如果字典中没有这个基础文件名，或者当前文件有版本号而字典中的没有
                if base_name not in file_versions or (has_version and not file_versions[base_name][1]):
                    file_versions[base_name] = (key, has_version)
    
    # 从字典中提取最终的文件列表
    for key, has_version in file_versions.values():
        filtered_files.append(key)
    
    return filtered_files

def download_file(bucket, key, local_path):
    """下载单个文件"""
    if os.path.exists(local_path):
        # 如果文件已存在且大小不为0，则跳过
        if os.path.getsize(local_path) > 0:
            return False
    
    # 确保目录存在
    os.makedirs(os.path.dirname(local_path), exist_ok=True)
    
    # 下载文件
    s3 = boto3.client('s3', config=boto3.session.Config(signature_version=botocore.UNSIGNED))
    s3.download_file(bucket, key, local_path)
    return True

def download_scenario_data(model, scenario, variables, base_dir, year_ranges, max_workers=5, strip_variant=False):
    """下载指定模型和情景的数据"""
    bucket = 'nex-gddp-cmip6'
    variant = 'r1i1p1f1'  # 固定使用这个变体
    
    # 获取该情景的年份范围
    if scenario in year_ranges:
        year_range_list = year_ranges[scenario]
    else:
        print(f"警告: 未指定{scenario}的年份范围，将下载所有可用数据")
        year_range_list = [(None, None)]  # 不限制年份
    
    # 注意：添加了顶级目录 'NEX-GDDP-CMIP6' 到路径中
    base_prefix = f"NEX-GDDP-CMIP6/{model}/{scenario}/{variant}"
    
    # 遍历所有变量
    for variable in variables:
        variable_prefix = f"{base_prefix}/{variable}/"
        print(f"正在获取{variable_prefix}的文件列表...")
        
        try:
            all_file_keys = list_s3_objects(bucket, variable_prefix)
            
            # 如果没有文件，则继续下一个变量
            if not all_file_keys:
                print(f"警告: 未找到{variable_prefix}下的文件")
                continue
            
            # 根据年份范围筛选文件
            file_keys = []
            for start_year, end_year in year_range_list:
                if start_year is not None and end_year is not None:
                    year_filtered_files = filter_files_by_year_with_version_priority(all_file_keys, start_year, end_year)
                    print(f"在{start_year}-{end_year}年份范围内找到{len(year_filtered_files)}个文件")
                    file_keys.extend(year_filtered_files)
                else:
                    file_keys = all_file_keys
                    print(f"未指定年份范围，将下载所有{len(file_keys)}个文件")
            
            if not file_keys:
                print(f"警告: 在指定的年份范围内未找到{variable_prefix}下的文件")
                continue
                
            print(f"共找到{len(file_keys)}个符合条件的文件，开始下载...")
            
            # 使用线程池并行下载
            downloaded = 0
            with concurrent.futures.ThreadPoolExecutor(max_workers=max_workers) as executor:
                futures = []
                
                for key in file_keys:
                    # 处理本地路径
                    if strip_variant:
                        # 从AWS路径中提取组件
                        path_parts = key.split('/')
                        # 重组路径，跳过变体部分和顶级目录
                        # 格式: 模型/情景/变量/文件名
                        if len(path_parts) >= 6:  # 确保有足够的路径部分
                            new_key = f"{path_parts[1]}/{path_parts[2]}/{path_parts[4]}/{path_parts[5]}"
                            local_path = os.path.join(base_dir, new_key)
                        else:
                            # 如果路径结构不符合预期，使用原始路径
                            local_path = os.path.join(base_dir, key)
                    else:
                        local_path = os.path.join(base_dir, key)
                        
                    futures.append(
                        executor.submit(download_file, bucket, key, local_path)
                    )
                
                # 显示进度条
                for future in tqdm(concurrent.futures.as_completed(futures), total=len(futures), 
                                  desc=f"{model}/{scenario}/{variable}"):
                    if future.result():
                        downloaded += 1
            
            print(f"完成{model}/{scenario}/{variable}的下载，下载了{downloaded}个新文件")
            
        except Exception as e:
            print(f"下载{model}/{scenario}/{variable}时出错: {str(e)}")

def main():
    # 解析年份范围
    historical_range = None
    if HISTORICAL_YEARS:
        years = HISTORICAL_YEARS.split('-')
        if len(years) == 2:
            historical_range = (int(years[0]), int(years[1]))
    
    ssp_nearterm_range = None
    if SSP_NEARTERM:
        years = SSP_NEARTERM.split('-')
        if len(years) == 2:
            ssp_nearterm_range = (int(years[0]), int(years[1]))
    
    ssp_midcentury_range = None
    if SSP_MIDCENTURY:
        years = SSP_MIDCENTURY.split('-')
        if len(years) == 2:
            ssp_midcentury_range = (int(years[0]), int(years[1]))
    
    ssp_endcentury_range = None
    if SSP_ENDCENTURY:
        years = SSP_ENDCENTURY.split('-')
        if len(years) == 2:
            ssp_endcentury_range = (int(years[0]), int(years[1]))
    
    # 为每个情景定义年份范围
    year_ranges = {}
    if historical_range:
        year_ranges['historical'] = [historical_range]
    
    # 对SSP情景，添加近期、中世纪和世纪末三个时间段
    ssp_ranges = []
    if ssp_nearterm_range:
        ssp_ranges.append(ssp_nearterm_range)
    if ssp_midcentury_range:
        ssp_ranges.append(ssp_midcentury_range)
    if ssp_endcentury_range:
        ssp_ranges.append(ssp_endcentury_range)
    
    if ssp_ranges:
        for scenario in SCENARIOS:
            if scenario.startswith('ssp'):
                year_ranges[scenario] = ssp_ranges
    
    print(f"开始下载 {MODEL} 模型的 {', '.join(SCENARIOS)} 情景数据")
    print(f"将下载以下变量: {', '.join(VARIABLES)}")
    print(f"保存路径是否移除变体: {'是' if STRIP_VARIANT else '否'}")
    print(f"数据将保存到: {OUTPUT_DIR}")
    print("年份范围设置:")
    if historical_range:
        print(f"  - historical: {historical_range[0]}-{historical_range[1]}")
    if ssp_nearterm_range:
        print(f"  - SSP情景近期: {ssp_nearterm_range[0]}-{ssp_nearterm_range[1]}")
    if ssp_midcentury_range:
        print(f"  - SSP情景中世纪: {ssp_midcentury_range[0]}-{ssp_midcentury_range[1]}")
    if ssp_endcentury_range:
        print(f"  - SSP情景世纪末: {ssp_endcentury_range[0]}-{ssp_endcentury_range[1]}")
    
    for scenario in SCENARIOS:
        download_scenario_data(
            MODEL, 
            scenario, 
            VARIABLES, 
            OUTPUT_DIR,
            year_ranges,
            max_workers=WORKERS,
            strip_variant=STRIP_VARIANT
        )
    
    print("所有下载任务完成!")

if __name__ == "__main__":
    main()
```
