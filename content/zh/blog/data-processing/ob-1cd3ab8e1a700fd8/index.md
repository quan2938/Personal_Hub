{
  "title": "数据准备-Harmonized Landsat and Sentinel-2数据集简介",
  "date": "2026-06-15",
  "draft": false,
  "math": true,
  "obsidian_published": true
}


**场景描述**：简要介绍一下NASA主导的遥感数据融合项目的数据产品，全称是：Harmonized Landsat and Sentinel-2（陆地卫星-哨兵2协同计划），这个项目对来自landsat和sentinel卫星的观测数据进行统一标准化处理，生成了基于sentinel和landsat的两套卫星。两套卫星数据互补以形成一个整体数据集，可以在统一的时间序列来实现高频观测，2013年4月至今，30m分辨率，全球时间分辨率的中位数为1.6天

---
## 项目背景
由美国国家航空航天局（NASA）和美国地质调查局（USGS）联合开展的陆地卫星（Landsat）联合开展的Landsat项目在过去几十年以来一直是监测地球表面变化的重要工具，然而这个项目却有一个关键的局限性：8天的重访周期依然难以满足在短时间内发生在地表的事件（野火/洪水/干旱等）

2015年后，欧洲航天局（ESA）先后发射的Sentinel-2A和Sentinel-2B和Landsat系列都属于光学卫星系列并且有着十分相似的光谱特征（[参见论文table1](https://www.sciencedirect.com/science/article/pii/S0034425725001270?via%3Dihub)），并且有着更高的时间分辨率（5天）。这些特性为两种卫星产品的数据融合提供了新的契机，以生产出更高时间分辨率的卫星产品。

在NASA戈达德太空飞行中心（GSFC）一个科学团队的领导下，美国地质调查局（USGS）、NASA和欧洲航天局（ ESA）开始着手整合Sentinel-2和Landsat卫星的功能。这一想法催生了协调Landsat和Sentinel-2（HLS）项目，这是NASA的一项计划，旨在将Landsat和Sentinel-2卫星上搭载的陆地成像仪（OLI）和多光谱成像仪（MSI）的数据无缝整合，生成统一的产品。

根据NASA新闻报道：“[HLS was the most-downloaded NASA data product in fiscal year 2024](https://science.nasa.gov/missions/landsat/a-new-and-improved-harmonized-landsat-and-sentinel-2-dataset/)”

2018年，在意大利举办的“Land Product Validation and Evolution (LPVE) 2018”会议上，有一个关于[这个项目的presentation](chrome-extension://efaidnbmnnnibpcajpcglclefindmkaj/https://earth.esa.int/eogateway/documents/20142/37627/09_30_09_50_LPVE2018_HLS_claverie.pdf/f78ba2d4-0f04-de18-2814-19a68e088e4d)

HLS设计理念是：把两套不同的卫星，做成一个统一的时间序列

**按**：以上的背景介绍主要参考来自NASA的新闻文章，以及补充了一些其他背景知识，我有做少量删改：“[陆地卫星和哨兵2号的协调统一：合作驱动创新](https://science.nasa.gov/science-research/earth-science/harmonized-landsat-and-sentinel-2-collaboration-drives-innovation/)”
**再按**：把这些内容也写在数据介绍里面，有助于全面了解特定的数据产品，了解这些背景知识对于如何正确使用数据以及将来的写作会有益处
**再再按**：注意关于这个HLS项目，要避免一个误解，该项目不是将Landsat影像与Sentinel‑2影像进行逐像元融合，从而生成一个新的融合影像产品。而是对来自不同卫星的观测数据进行标准化处理，包括大气校正、空间重采样、BRDF归一化以及光谱响应一致化等，使其在空间分辨率、几何定位和辐射特性上具有一致性。在此基础上，分别生成Landsat产品（HLSL30）和Sentinel‑2产品（HLSS30），因此，关于HLS项目的产品，更多的是在时间维度上进行联合使用，从而构建高时间分辨率的观测时间序列（约2–3天），具体可以参考下文这个流程图
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260615164747075.png)

## 数据内容
HLS项目下有两个数据集HLSS30 V2.0和HLSL30 v2.0，以及分别对应的植被指数产品，两个数据集搭配使用实现高频观测，目前已经发展到HLS V2.0版本，空间分辨率为30m，自2013年起实现了近乎全球覆盖，全球时间分辨率的中位数为1.6天（注意不同地区有差异）
[数据介绍](https://www.earthdata.nasa.gov/data/projects/hls)

### HLS Sentinel-2 Multi-spectral Instrument Surface Reflectance Daily Global 30m v2.0(HLSS30 V2.0)
一开始看到下面这个30m分辨率会有点疑惑，因为印象中sentinel影像的分辨率是10m，但是注意sentinel影像的分辨率是根据波段不同而不同的，

而在这个HLSS30 V2.0数据集里面，所有波段都重新采样到了30m，这也方便和landsat 30m分辨率进行融合
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260615154824236.png)

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260615154903252.png)

### HLS Landsat Operational Land Imager Surface Reflectance and TOA Brightness Daily Global 30m v2.0（HLSL30 v2.0）
这个其实基本就是“最原始”的landsat数据，不过在HLS这个项目里面，被称为“HLSL30 v2.0”
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260615160157107.png)

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260615160223689.png)

###  HLS Sentinel-2 Multi-spectral Instrument Vegetation Indices Daily Global 30 m V2.0（HLSS30_VI）
这个是由Sentinel系列卫星衍生出来的植被指数产品
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260615160626300.png)

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260615160651840.png)

### HLS Operational Land Imager Vegetation Indices Daily Global 30 m V2.0（HLSL30_VI)
这个是由Sentinel系列卫星衍生出来的植被指数产品
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260615160828579.png)

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260615160859359.png)

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260615162943549.png)

## HLS30观测频率
以达拉斯为例，可以看到在HLSL30数据集里面，观测记录有：
* 2026-6-08
* 2026-5-31
在HLSS30S数据集里面，观测记录有：
* 2026-6-12
* 2026-6-09
* 2026-6-07
* 2026-6-04
* 2026-6-02
* 2026-6-01
* 2026-5-30

因此，结合这两个数据集在观测频率上的互补，就可以实现对某地的高频观测
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260615180629198.png)

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260615180656343.png)

### 关于卫星的重访周期
大家都熟知landsat卫星的重访周期是16天，双星可以达到8天。sentinel卫星双星可以达到5天

但是要避免一个误区，这些都是理论重访周期。因为地球是一个球体，卫星都是极轨运行，landsat8/9影像的条带宽度为185km，sentinel2影像条带宽度为290km

以landsat为例
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260615185221969.png)

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260615184844853.png)
由于是双星运行，理论上重访周期应该是8天，条带之间不可避免的会有重叠，如果某个地点正好处于重叠区，那么这个地点的重访周期会显著缩短，搭配上图可以很清楚看到，越是高纬度地区，条带重叠可能性越大，重访周期可能越短
- 在中纬度地区，相邻轨道的边缘重叠可使实际重访时间缩短至 4-5 天。
- 在高纬度及极地地区，重访频次甚至可以达到 1-2 天一次。

我们常说的Landsat7/8或者Sentinel2的重访周期，实际上是针对**赤道及低纬度地区**的周期

而对于sentinel2影像，由于带幅更宽（290 km），所以重访周期要明显低于Landsat

**按**：对于不太熟悉遥感数据的朋友，这其实一直以来是一个小误区，甚至很多经常使用遥感数据的朋友也没太在意过这个，rse，isprs，jag等很多专业论文上提到遥感数据时间分辨率的时候，也鲜有备注说明这种重访周期是在一个前提条件（赤道及低纬度地区）下的值，经常是一笔带过，这种数据说明的不规范会给很多新手造成不少困惑

## HLS数据质量评价
重点可以看这篇论文：[The Harmonized Landsat and Sentinel-2 version 2.0 surface reflectance dataset](https://www.sciencedirect.com/science/article/pii/S0034425725001270?via%3Dihub)

这篇论文对HLS产品有着详细的介绍，如果要用这个数据，建议仔细看一下这篇文章，以下粗略介绍一下：

HLSS30,HLSL30的波段一致性较好
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260615192020097.png)

HLSS30,HLSL30的植被指数产品在一致性上也较好
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260615191940937.png)

## 总结
关于这个HLS项目，本质是通过协调landsat7/8和sentinel2影像，进行一致的标准化处理，包括大气校正、空间重采样、BRDF归一化以及光谱响应一致化等，生产出两套可以衔接使用的遥感数据集，而不是将Landsat影像与Sentinel‑2影像进行逐像元融合，从而生成一个新的融合影像产品

但是提供的HLSS30 V2.0，HLSL30 v2.0也具有一些独立的使用价值，并且在数据下载方式上也更加多元

数据可以直接通过[earthdata](https://www.earthdata.nasa.gov/)，搜索“HLS”关键词进行检索，在GEE上应该也上线了

**按**：也是🤔，比较这个项目主要是满足高频观测的需求，所以在数据分发上会更加多元和用户友好一点

