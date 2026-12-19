{
  "title": "数据准备-2015年全球100m分辨率森林管理数据（人工林、种植林等）",
  "date": "2025-08-07",
  "draft": false,
  "math": true,
  "obsidian_published": true
}



**场景描述**：经常被各类数据搞得迷糊，查找数据过程中看到了一个zenodo上2015年全球100m分辨率森林管理数据，这个“森林管理数据”主要是将全球森林分为自然再生林（无人类活动），自然再森林（有人类活动），人工种植林等6类数据，用ob写个推文记录一下，加深一下理解，以后也好索引

数据地址：https://zenodo.org/records/5879022
原文链接：https://www.nature.com/articles/s41597-022-01332-3

Global forest management data for 2015 at a 100 m resolution

Lesiv, Myroslava, et al. "Global forest management data for 2015 at a 100 m resolution." Scientific Data 9.1 (2022): 199.


**以下是对zenodo仓库界面，关于这个仓库提供的各类文件的介绍**

---
## reference_data_set_updated
提供的是一个csv文件，指的是“参考数据集”，包含全球范围内森林地块的地理和分类信息，主要用于标识和分类不同的土地利用和管理类型
关于这个csv文件里面属性信息如下：
- **ID**：唯一的地点标识符
- **Latitude, Longitude**：100米×100米像素中心点的经纬度坐标
- **Land_use_ID**：土地利用类别，具体分类如下：
    - 11：无任何人类活动迹象的自然再生林，例如原始森林
    - 20：有明显人类活动迹象的自然再生林，例如伐木、皆伐等
    - 31：人工种植林
    - 32：用于木材的短周期种植园
    - 40：油棕种植园
    - 53：农林复合经营
- **Flag**：数据来源标识：
    - 1：众包位置数据
    - 2：控制数据集
    - 0：专家根据机会主义方法进行的额外分类

## FML_v3-2_with-colorbar.tif
提供了2015年的全球100米分辨率的森林管理地图，也是这个仓库的主力数据
应该是不同的数字代表如上所述的各种类型，
tif格式，将近1.5G，arcgis pro打开还是有点慢的，
如下：
![Clip_2024-11-07_16-15-25.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202411071616218.png)

如果只要下载区域数据，可以直接看下文作者提供的瓦片数据，在tiles v3.2.zip文件中

## tiles v3.2.zip
提供的是各个区域的瓦片数据，这样也方便下载一点
数据结构如图：
![Clip_2024-11-07_17-07-35.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202411071709597.png)

部分数据情况：
![Clip_2024-11-07_17-08-42.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202411071709598.png)

## ProbaV_LC100_epoch2015_global_v2.0.3_forest-management--layer-proba_EPSG-4326.tif
上文的FML_v3-2_with-colorbar.tif应该是用随机森林方法生产的，而这里这个文件提供的是，**每个像素被分类为特定森林管理类型的概率值**，

注意这个文件要在网页底端点击version2.0（version1.0）后才能找到这个文件
![Clip_2024-11-07_16-14-53.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202411071614848.png)

这个文件还蛮重要的，打开一看发现
好家伙，这预测概率值低于60%的区域还不少啊
![Clip_2024-11-07_16-55-37.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202411071656889.png)

所以说，在实际应用“2015年的全球100米分辨率的森林管理地图”的时候，其实是应该要注意一下筛选问题，比如尽量筛选出那些概率在60%，70%以上的地区进行分析

**按**：以上是个人观点，求准的话建议看原文，毕竟观察这个概率tif文件发现，从视觉上看，在这个数据集中，随机森林分类预测类别的概率显示，几乎全球一半的地区的预测概率要低于60%，这也太奇怪了，也可能是我理解错了？

## Validation data set
验证数据集，关于这个csv文件里面属性信息如下：
- **ID**：唯一标识每个100米×100米像素的编号。
- **Latitude, Longitude**：每个像素中心点的地理坐标（纬度和经度）
- **Primary Land Use**：主要土地利用类别
- **Secondary Land Use**：次要土地利用类别
**按**：这里提到的“土地利用类别”，应该就是reference_data_set_updated.csv这个文件里面的各种类型
数据情况如下：
![Clip_2024-11-07_16-28-10.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202411071628827.png)

## original_crowdsourced_data.csv
从众包平台收集的原始的众包数据
这个csv文件中各个属性的具体含义，在下载界面上作者提供了一个readme_original_crowdsourced_data.txt的文件说明这个csv表的各个属性信息，
如下
![Clip_2024-11-07_16-41-31.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202411071641452.png)

关于CSV文件的数据结构，以下是部分截图
![Clip_2024-11-07_16-36-15.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202411071636843.png)

## FAO FRA statistics VS mapped classes.csv
将联合国粮食及农业组织（FAO）森林资源评估（FRA）的统计数据与映射的森林管理类别进行比较
**按**：这个其实我没看太懂，也用不太到，直接看图吧

数据部分截图如下：
![Clip_2024-11-07_16-43-58.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202411071644371.png)

关于上图中，各个属性的含义，作者给了一个说明文件（虽然我也没怎么看懂）
如下：
![Clip_2024-11-07_16-52-14.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202411071652893.png)

## 总结
主要使用的应该也就是FML_v3-2_with-colorbar.tif这个文件，其他的诸如original_crowdsourced_data.csv这种文件也其实蛮有价值的，作者在这篇文章用到的验证数据也很有价值，在其他研究也可以使用

数据生产的详细过程建议看原文，我这里只是对这个数据感兴趣所以直接跳到数据下载地址进行查阅的，会有不太仔细的地方，不足的地方可以直接留言讨论，这篇推文主要是节约一些对原文数据的阅读成本

不过看到这个ProbaV_LC100_epoch2015_global_v2.0.3_forest-management-layer-proba_EPSG-4326.tif文件属实让人觉得有点奇怪，这预测概率有点感人啊

不过总体上这个数据集，以及附带的数据也能起到一部分作用吧，可以有选择性的用用
