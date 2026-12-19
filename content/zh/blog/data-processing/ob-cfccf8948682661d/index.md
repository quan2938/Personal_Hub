{
  "title": "数据准备-使用esgf-pyclient包批量下载ESGF网站上的CMIP6数据",
  "date": "2025-08-07",
  "draft": false,
  "math": true,
  "obsidian_published": true
}



**场景描述**：使用esgf-pyclient包自定义批量下载ESGF网站上的CMIP6数据，速度比起网页下载会要快很多，可以自定义检索变量，气候模型，情景等。我是在VS下运行使用python代码的。
代码的主力是ai写的，我主要是调试修改了一下。

## 准备conda环境
在之前这个文档中，延用的是这个文档中临时创建的conda环境[准备conda环境](../ob-2bdf54fbae991610/#准备conda环境)

在此之前，这个`temp_env`环境下，只安装了boto3包

**按**：这个包是用于与亚马逊（AWS）网络服务进行交互的包，亚马逊云上有经过降尺度的CMIP6数据，详见上篇推文[数据准备-使用python-boto3包批量下载NASA的NEX-GDDP-CMIP6数据](../ob-2bdf54fbae991610/)

### 安装python包
激活conda环境后（如有），需要安装包：requests，tqdm，esgf-pyclient

requests，tqdm包，使用`conda install`命令可以很简单的安装好

esgf-pyclient包是在conda-forge这个通道，安装过程如下
1. `conda config --add channels conda-forge` 把这个通道添加到conda配置中
2. `conda install esgf-pyclient`

## 数据下载
下载过程中，可能遇到的一个问题
如下图
![Clip_2025-05-29_18-01-13.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202505291801496.png)


``` python
# -*- coding: utf-8 -*-
# 这是一个用于从 ESGF (Earth System Grid Federation) 下载 CMIP6 数据的脚本
# 代码主力ai写的，那些默认的注释我都保留了方便理解
# 几个下载节点我测试了一下，代码中使用的这个目前是可以用的（20250529）
# 这个网站在重大更新，有些节点正在更新和数据迁移，有些节点是不能访问的（https://wcrp-cmip.org/esgf-information/
# 难怪前段时间网站一直不稳定，好早以前我已经把数据下载存档好了，现在基本没咋用这个代码了
# 如下代码应该是可以直接run的，有问题自己多捣鼓捣鼓吧，我测试了一下是可以运行的
# 代码仅供参考，建议下载完数据后检查一下数据是否有误，符合需求
# 注意修改search_params部分和download_dir部分
import os
import os.path as op
import requests
from tqdm import tqdm
import concurrent.futures

# 解决Windows上的HOME环境变量问题
if 'HOME' not in os.environ:
    if 'USERPROFILE' in os.environ:
        os.environ['HOME'] = os.environ['USERPROFILE']
    else:
        os.environ['HOME'] = os.path.abspath('.')

# 确保.esg目录存在
esg_dir = op.join(os.environ['HOME'], '.esg')
os.makedirs(esg_dir, exist_ok=True)

# 设置环境变量以避免警告
os.environ["ESGF_PYCLIENT_NO_FACETS_STAR_WARNING"] = "on"

# 导入ESGF模块
from pyesgf.search import SearchConnection

def download_file(url, local_filename):
    """下载单个文件"""
    try:
        with requests.get(url, stream=True) as r:
            r.raise_for_status()
            total = int(r.headers.get('content-length', 0))
            
            with open(local_filename, 'wb') as f, tqdm(
                desc=os.path.basename(local_filename),
                total=total,
                unit='B',
                unit_scale=True,
                unit_divisor=1024,
            ) as bar:
                for chunk in r.iter_content(chunk_size=8192):
                    size = f.write(chunk)
                    bar.update(size)
        
        print(f"文件已下载: {local_filename}")
        return True
    except Exception as e:
        print(f"下载 {os.path.basename(local_filename)} 时出错: {e}")
        return False

def main():
    search_params = {
        'project': 'CMIP6',
        'source_id': 'MPI-ESM1-2-HR',
        'experiment_id': 'ssp585',
        'variable': 'hus',
        'frequency': 'day',
        'limit': 10,
        #'nominal_resolution': '100km'
        'variant_label': 'r1i1p1f1'  
    }
  # 以上这些搜索参数，在esgf网站上（https://aims2.llnl.gov/search）可以直接搜索到对应的数据集
  # 一般建议在esgf网站上先搜索到对应的数据集，然后将搜索参数复制到这里进行下载，一些变量名称可能需要调整，多试试吧

    print("正在连接到ESGF节点并执行搜索...")

    conn = SearchConnection('https://esgf-node.ipsl.upmc.fr/esg-search', distrib=True)
    ctx = conn.new_context(**search_params)
    results = ctx.search()
    
    # 如果搜索节点不可以用，可以尝试以下其他节点
    # https://esgf-data.dkrz.de/esg-search
    # https://esgf-index1.ceda.ac.uk/esg-search


    # 显示搜索结果
    print(f"\n找到 {len(results)} 个数据集:")
    for i, dataset in enumerate(results):
        print(f"{i+1}. {dataset.dataset_id}")
    
    if len(results) == 0:
        print("未找到符合条件的数据，请调整搜索参数")
        return
    
    selection = int(input("\n请选择要下载的数据集 (1-{0}): ".format(len(results)))) - 1
    if selection < 0 or selection >= len(results):
        print("无效的选择")
        return
    
    dataset = results[selection]
    print(f"\n选择的数据集: {dataset.dataset_id}")
    
  
    download_dir = "E:\\99temp"
    os.makedirs(download_dir, exist_ok=True)
    print(f"下载目录: {download_dir}")
    
    # 获取文件列表
    print("\n正在获取文件列表...")
    file_ctx = dataset.file_context()
    files = file_ctx.search()
    print(f"该数据集包含 {len(files)} 个文件")
    
    # 准备下载任务
    download_tasks = []
    for file in files:
        local_filename = op.join(download_dir, file.filename)
        download_tasks.append((file.download_url, local_filename))
    
    print(f"\n准备并行下载 {len(download_tasks)} 个文件到 {download_dir}")
    
    # 设置并行下载线程数
    max_workers = int(input("请输入并行下载线程数 (建议: 3-5, 默认为3): ") or "3")
    
    # 开始下载
    print(f"\n启用并行下载，线程数: {max_workers}")
    print("开始下载...")
    
    # 并行下载文件
    successful = 0
    failed = 0
    
    with concurrent.futures.ThreadPoolExecutor(max_workers=max_workers) as executor:
        future_to_url = {
            executor.submit(download_file, url, filename): (url, filename) 
            for url, filename in download_tasks
        }
        
        for future in concurrent.futures.as_completed(future_to_url):
            url, filename = future_to_url[future]
            try:
                if future.result():
                    successful += 1
                else:
                    failed += 1
            except Exception as e:
                print(f"下载 {os.path.basename(filename)} 时出错: {e}")
                failed += 1
    
    # 打印结果摘要
    print("\n下载完成!")
    print(f"成功: {successful} 个文件")
    print(f"失败: {failed} 个文件")
    
    if failed > 0:
        print("\n注意: 部分文件下载失败，可能是由于网络问题。")
        print("您可以尝试重新运行程序。")

if __name__ == "__main__":
    main()
```
