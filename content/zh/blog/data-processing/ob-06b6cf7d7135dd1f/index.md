{
  "title": "数据准备-SMAP L4 土壤湿度数据&SMAP 土壤湿度1km降尺度数据简介",
  "date": "2025-08-07",
  "draft": false,
  "math": true,
  "obsidian_published": true
}

**场景描述**：
主要介绍：1）SMAP的L4级产品，尤其是SPL4SMGP和SPL4SMAU的区别。该产品提供root zone soil moisture（0-100cm）和surface soil moisture（0-5cm），时间分辨率为3h，空间分辨率为9km，时间范围：31 March 2015 - present，注意<u>L4级的产品是卫星与模型融合得到的数据产品</u>。2）SMAP 1km降尺度数据，提供全球2015-2024年1km日分辨率的土壤湿度数据（0-5cm）。文末简要介绍了两类数据的下载方式

ps：记录得可能有点乱，其实是好久以前写的两份ob了，索性合并一下发出来了

## SMAP卫星数据概括
先针对SMAP卫星做一个简单的介绍
SMAP卫星数据概括，直接上链接：[数据概括](https://smap.jpl.nasa.gov/data/?_ga=2.28795324.1244297962.1733329978-1386258155.1733329978)

以下是概括图
![Clip_2024-12-04_11-00-36.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202412041100775.png)
按：图片来自《SMAP Handbook》。

### SMAP卫星产品的数据类型
如下所示
![Clip_2024-12-04_11-13-59.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202412041114206.png)

### SMAP数据检索
在[SMAP数据介绍网页上](https://nsidc.org/data/smap/data?field_data_set_keyword_value=5)提供的检索服务上进行检索
![Clip_2024-12-04_11-28-15.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202412041128825.png)

#### SPL4SMAU和SPL4SMGP的区别
上图看到，L4提供的这两个产品都包含ROOT ZONE SOIL MOISTURE 和 SURFACE SOIL MOISTURE的信息，但是到底有啥区别这两个数据？

查询了几个文档，发了个email后大概弄清楚了，如下：

**信息来源1**：[Soil Moisture Active Passive (SMAP) Mission Level 4 Surface and Root Zone Soil Moisture (L4_SM) Product Specification Document](https://gmao.gsfc.nasa.gov/pubs/docs/Reichle1075.pdf)
这里的来源应该是一个“产品规格文档”，如下：
![Clip_2024-12-04_14-41-36.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202412041442930.png)

**信息来源2**：[SMAP L4 Global 9 km EASE-Grid Surface and Root Zone Soil Moisture, Version 7](https://nsidc.org/sites/default/files/documents/user-guide/multi_spl4smau-v007-userguide.pdf#page=3.63)
这里的来源是一个用户指南文档，这个文档里面提供的信息或许更全面一点，如下
![Clip_2024-12-04_15-07-08.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202412041507673.png)

这个文档里面<u>还介绍了SMAP L4提供的各项产品的具体信息，文件命名方式等内容，这里就不赘述了</u>

**信息来源3**：
一开始是直接发email咨询的，上午发信，下午就回信了，具体如下：
![Clip_2025-01-12_17-15-47.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202501121715676.png)

**总结**
简而言之，
1. SPL4SMGP最常用，提供的是“3-hour time-average values”后面我在GEE上查询了一下，GEE提供的是SPL4SMGP数据（截止1/12/2025），如下：![Clip_2024-12-04_11-35-16.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202412041135482.png)

2. SPL4SMAU提供的是一个“instantaneous (snapshot) values every 3 hours”如果有什么涉及到EnKF analysis process，才更推荐这个数据

##  SMAP 1KM 降尺度数据情况
数据地址：[数据地址链接](https://nsidc.org/data/nsidc-0779/versions/1#anchor-documentation)
文件信息：[文件信息链接](https://nsidc.org/sites/default/files/documents/user-guide/nsidc-0779-v001-userguide.pdf#page=3.24)

### 数据情况
全球2015-2024年1km日分辨率的土壤湿度数据（5cm），由MODIS地表温度产品和SMAP Half-Orbit 9 km EASE-Grid 土壤湿度产品降尺度而来

原文描述为“Specifically, <u>MODIS land surface temperature data</u> is used with the
<u>SMAP Enhanced L2radiometer Half-Orbit 9 km EASE-Grid Soil Moisture product </u>in a downscaling algorithm to estimate soil moisture”

### 文件信息
偷个懒，直接上图吧
![Clip_2024-12-01_09-58-28.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202501121730083.png)

意思是，单个tif文件包含两个波段，
band1： SMAP 卫星 L 波段辐射计获取的下行轨道土壤湿度数据，观测时间是6AM
band2： SMAP 卫星 L 波段辐射计获取的上行轨道土壤湿度数据，观测时间是6PM

一般来说，由于凌晨地表较冷，土壤湿度会偏高一点。傍晚时候地表温度较高，土壤湿度会偏低一点。

### 时空信息
时间信息：2015年4月1日-2024年6月29日 ，日分辨率

空间信息，直接看图吧
![Clip_2024-12-01_10-04-06.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202501121730084.png)

在arcgis pro打开某一天tif，显示如下：
![Clip_2024-12-01_10-04-59.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202501121730085.png)

看来这个数据使用之前，最好转换一下投影

### 数据质量
![Clip_2024-12-01_10-12-28.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202501121730086.png)

也就是说：
1. 与站点实测相比，SMAP卫星得到的1km和9km数据都存在高估的趋势
2. 降尺度的性能在中低纬度，温暖月份的表现更好
3. 山脉，植被茂密区，地形起伏较大的区域，降尺度性能下降
4. 极端湿润月份和极端干旱月份下降尺度性能会下降

对这个降尺度方法与误差评价的更多细节，参考[论文1](https://acsess.onlinelibrary.wiley.com/doi/full/10.1002/vzj2.20182)
关于这个文档与数据的更多细节，同时也可以参考[论文2](https://www.sciencedirect.com/science/article/pii/S0022169420305035?via%3Dihub)

## 数据下载
建议采用python的access包下载的SMAP数据
之前的推文介绍了如何下载（最后的示例中），这里就不赘述了

另外，GEE提供SPL4SMGP数据的下载，也可以上GEE下载这个数据
