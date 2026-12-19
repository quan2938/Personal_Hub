{
  "title": "论文快报-使用机器学习方法反演草地AGB的文献简述",
  "date": "2026-02-09",
  "draft": false,
  "math": true,
  "obsidian_published": true
}


**场景描述**：对几篇采用机器学习方法，反演草地AGB的文章进行了一些小结，概括得比较简略，主要是关注这些文章的采样数据，建模策略，以及建模结果。对其他场景的生物参量的反演也有一定参考价值，分了好几次看完的，概括得比较马虎，但推荐阅读

---
## 文章1：A machine learning scheme for estimating fine-resolution grassland aboveground biomass over China with Sentinel-1/2 satellite images

发表期刊：Remote Sensing of Environment
原文链接：[A machine learning scheme for estimating fine-resolution grassland aboveground biomass over China with Sentinel-1/2 satellite images](https://www.sciencedirect.com/science/article/pii/S0034425724003353#bb0090)
### 研究区和采样点分布
研究区为全国范围，采样点数据来自中国国家林业和草原局发布的《2020年全国草地资源清查报告》，共17421个采样数据（7-8月采样）
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103103611580.png)

### 环境因子
作者在文中一共用了31个环境因子
（但是注意，在最后采用的模型中，并没有全部的使用这31个环境因子）
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103153848446.png)
### 建模方案
#### 使用的6种机器学习算法
作者这里提到了六个机器学习模型的优缺点，以及相应的引用，可以参考看一下
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103104025809.png)

#### 验证方案
采用的是测试集与训练集，然后结合交叉验证的方法进行的验证
首先，将70%的样本划分为5个相等大小的子集用于模型训练，剩余30%的样本作为独立测试数据。最终的AGB模型使用完整数据集通过5折交叉训练方案建立
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103104140766.png)

#### 预测变量的特征筛选
使用31个变量的多种组合（共104,047种）进行模拟，考虑变量间的共线性问题，最终选出63个变量组合用于进一步分析

然后进行蒙特卡洛模拟研究，目的是评估不同变量组合和机器学习算法在估算草地地上生物量（AGB）方面的表现，

然后使用三种统计指标来衡量模型表现：
MAE（平均绝对误差）， R²（决定系数） RMSE（均方根误差
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103104756326.png)

**按**：这里提到的蒙特卡洛模拟，目的应该是为了系统评估不同变量组合在机器学习模型中对AGB估算的影响，我觉得简而言之，就是一种“特征的筛选与评价的方法”，因为作者使用了高达31个变量，这31个变量之间肯定存在一些共线性的关系（比如土壤因子中，有机碳和粘土比例，这两个因子分布模式就可能很相似），

### 建模结果
可以看到：
1. 六个机器学习模型之间差异很大，R方介于0.29（SVM）-0.68（RF）之间
2. 相比较下，RF的效果是最好的
3. 31个变量驱动的结果的平均R方为0.46，特征选择后（也就是蒙特卡洛模拟后），平均R方为0.49，这说明越多的变量并不能显著提高建模性能
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103111627804.png)

## 文章2：Estimating above ground biomass as an indicator of carbon storage in vegetated wetlands of the grassland biome of South Africa
发表期刊：International Journal of Applied Earth Observation and Geoinformation
原文链接：[Estimating above ground biomass as an indicator of carbon storage in vegetated wetlands of the grassland biome of South Africa](https://www.sciencedirect.com/science/article/pii/S0303243419300224)
### 研究区
位于南非的两处山地草原，看比例尺可以发现这个研究区是属于这几篇文章里面最小的了
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103161700536.png)

采样数据情况如下
注意，作者在这里，同时获取了现场的AGB采样数据和LAI的采样数据
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103170345640.png)

### 预测因子
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103170739588.png)

作者在这里并没有用到气候，土壤等这么一些环境因子。都是一些遥感指数，但是注意，与以往的建模策略不同，作者将LAI作为一个附加因子来构建AGB反演模型，这里没咋看明白，按理说sentinel1，sentinel2卫星是具有这个植被指数的？

但是作者似乎并不是这么直接用到卫星遥感的LAI指数，贴个原文在这里，不纠结这一步了，过~

（应该也用到了上述提到的LAI采样数据，难道是用LAI的采样数据，结合下面这段描述中用到的“LAI PROSAIL radiative transfer model”，构建的LAI地图，然后作为AGB的一个反演因子？）
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103171721518.png)

### 建模策略
其实都大差不差了，都是各种特征因子选择×各种机器学习方案选择，找到最优的策略

但是本文只用了RF这个机器学习方法

然后分为以下几种特征选择方案
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103172101027.png)

### 验证方案（变量选择方案）
作者通过R语言的caret包，通过一个指标——%IncMSE（百分比增加的均方误差来衡量变量的重要性）

用100个自助采样（bootstrap）的RF模型，训练集和验证集按70%/30%划分

计算每个变量的%IncMSE，取平均后排序

选出前10个最重要的变量用于最终建模
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103172835997.png)

### 建模结果
可以看到，
1. WV3的效果最好（WV3指的是WorldView 3传感器，空间分辨率低于 1 米）
2. 虽然WV3效果最佳，但相比sentinel2，性能提升其实也有限
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103173128548.png)

## 文章3：Estimating grassland aboveground biomass on the Tibetan Plateau using a random forest algorithm
发表期刊：Ecological Indicators

论文链接： [Estimating grassland aboveground biomass on the Tibetan Plateau using a random forest algorithm](https://www.sciencedirect.com/science/article/pii/S1470160X19301281)

### 研究区及采样点
如下图，作者一共获取了256个采样点，256个采样点来自两个来源
1. 已有文献中的文献资料中的92个样点（2005—2014年生长季（5—9月）进行）
2. 本研究实地调查得到的164个样点

按：注意下图中的三角形，似乎代表的是每个样点的生物量
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251015110747141.png)

### 环境因子数据
这里详细可以看论文用到的环境因子数据如下
1. 年均温
2. 年降水
3. DEM
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251015111703378.png)

#### 按
注意在遥感反演中，对于环境因子的数据，尤其是气象因素的环境因子，我们一般要选取一个长期的气象数据以代表该地区稳定的气象状态。比如在本文或者很多其他文章中，基本都是选择近20年的一个长期的气象数据，以得到年均的气象条件

亦或有些研究，为了更加的严谨，会计算得到近20年稳定的年均温以及建模年份相对气象稳定状态的一个偏差，也作为一个反演因子。比如说我计算得到2001-2020的20年的年均气温后，这个20年年均气温作为一个反演因子

但是考虑到每年的气候存在一定变异性，我们还可以计算建模年份的年均温，距离近20年年均温的一个温度偏离状况，也作为一个反演因子（文章1就是这么做的）

### 遥感植被指数
如下，遥感指数采用NDVI和EVI
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251015112915569.png)

### 随机森林
方法如下
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251015112747908.png)
注意，上面也提到，作者将80%样本点用于训练，20%用于验证

### 结果与讨论
#### 各个变量的重要性排序
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103102045821.png)

#### 不同变量组合下，性能差异
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103102131448.png)

6号模型效果最佳，如下
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103102158243.png)
后续的就不看了，结果应该不错

### 延申
利用这些采用数据，作者还发了另一篇文章，但是主题是：
[ Estimating the grassland aboveground biomass in the Three-River Headwater Region of China using machine learning and Bayesian model averaging](https://iopscience.iop.org/article/10.1088/1748-9326/ac2e85)

感觉这篇文章，更多的用不同的机器学习方法，然后评估预测的性能

这篇文章，作者在模型验证方面，采用的是交叉验证方法
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103103242037.png)

RF方法效果最佳
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103103321524.png)

## 文章4：Mapping pasture biomass in Mongolia using Partial Least Squares, Random Forest regression and Landsat 8 imagery
发表期刊：International Journal of Remote Sensing 
原文链接：[Mapping pasture biomass in Mongolia using Partial Least Squares, Random Forest regression and Landsat 8 imagery](https://www.tandfonline.com/doi/full/10.1080/01431161.2018.1541110)

### 研究区和采样点
研究区是蒙古国，一共553个采样点
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103155750265.png)

### 环境因子
这里作者的环境因子数据，似乎只用了遥感影像，没有用其他环境因子数据
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103160215834.png)

### 建模策略
作者用的是RF方法和偏最小二乘法 (PLS)，不多看了

### 建模结果
作者比较了一下两个模型的建模效果，以及各个变量的重要性，不多看了，效果应该还行~
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251103160856539.png)

## 总结
### 在模型选择上
 可以发现，RF方法，在所有机器学习方法里面几乎都是性能最好的

### 在预测变量上
预测变量越多，不代表性能越好，经过特征选择以后的预测性能会有所上升（从文章1来看，好像也没有特别明显）

有些文章，甚至可以不用考虑把气候，土壤等环境因子作为预测变量

有些更好的文章，还会把气候环境因子偏差（如文章1），作为一个预测变量

在预测变量的特征选择上
	文章1提到了用蒙特卡洛模拟，
	文章2提到了通过R语言的caret包，通过一个指标——%IncMSE（百分比增加的均方误差来衡量变量的重要性）

### 在验证方法上
1. 交叉验证
文章3中，提到的这篇文章[ Estimating the grassland aboveground biomass in the Three-River Headwater Region of China using machine learning and Bayesian model averaging](https://iopscience.iop.org/article/10.1088/1748-9326/ac2e85)，采用的是交叉验证，评估各个模型性能

2. 划分训练集/测试集

3. 针对样本量很少的情况（如文章2，只有62个样本，但依然采用训练集/测试集方法验证），可以采用的一个策略是在“自助采样（Bootstrap sampling）”中，划分训练集和测试集

自助采用指的是：从原始数据集中随机抽样，但抽样时是有放回的，也就是说同一个样本可以被抽到多次


### 在写作思路上
我以上那些记录，基本没咋记录这个，感觉基本就是这么一些套路

不同建模策略×不同预测因子＝不同情景组合

在不同传感器上（文章2中，提到的用的WV3的1m分辨率数据的建模结果，相比sentinel2，提升幅度其实没有特别大）

在各个建模策略的对比上
在预测因子的特征选择上（比如不同的特征选择方法）
在预测因子的重要性上（对AGB的影响）
AGB的时空格局分析

基本就是这么一些，构思写作思路的时候可以再去参考这些文章的结果，讨论部分是怎么写的，可以看看有哪些角度

文章1的参考价值较大，总结了很多AGB反演的文章，可以多看看
