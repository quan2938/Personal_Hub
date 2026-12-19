{
  "title": "文献详读-如何选用合适的GCMS进行火险研究：Evaluation of CMIP6 model performances in simulating fire weather spatiotemporal variability on global and regional scales",
  "date": "2026-11-03",
  "draft": false,
  "math": true,
  "obsidian_published": true
}

**场景描述**：CMIP6下有多达50余个global climate models(GCMs)，在火险指数计算领域，在计算资源有限的情况下如何选择最具有代表性的GCM作为气象驱动数据？这篇文章给了一个参考
**论文引用**：Gallo, Carolina, et al. "Evaluation of CMIP6 model performances in simulating fire weather spatiotemporal variability on global and regional scales." Geoscientific Model Development Discussions_ 2022 (2022): 1-31.

---

## 数据和方法
### 采用的气象数据
本文采用的全球气候模型(global climate model, GCMs)计算FWI，虽然FWI要求中午时分的气象变量，但是作者实际上采用的是
" The CFWIS typically requires observations of temperature, relative humidity and wind speed taken at noon local time, in addition to 24 h accumulated precipitation. For a consistent approach to the global analysis, daily values for <u>maximum temperature, mean wind speed, minimum relative humidity and total precipitation were used as proxies for noon conditions</u>. This approach is similar to that taken by Jolly et al. (2015) and Calheiros et al. (2021)."

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20261105104541463.png)

**按**：对于CFWIS的计算，虽然官方要求用中午时间，但是很多论文也采用：maximum temperature, mean wind speed, minimum relative humidity and total precipitation作为气象输入
**再按**：对于很多诸如ACCESS-CM2，CanESM这些来自cmip的气象模型，有些论文把他们简称为global climate model(GCM), 有些简称为Earth system model(ESM)，一般来说，GCM的使用重点是表示大气、海洋、陆面等物理气候过程，ESM使用重点是在物理气候模型基础上，进一步耦合碳循环等生物地球化学过程，不少论文将其混用，可以稍微注意一下。

## GEFF-ERA5和ERA5数据集
这里，GEFF-ERA5 本身就已经是一个现成的、完整的火险指数数据集，直接提供了 1979 年至今全球陆地（0.25° 分辨率）逐日连续的CFWIS各项指数，包括 FFMC、DMC、DC、ISI、BUI、FWI 和 DSR 等全部指数

作者采用了GEFF-ERA5 数据进行比较，但是更重要的是，基于之前采用GCMs驱动CFWIS的标准，作者采用ERA5的maximum temperature, mean wind speed, minimum relative humidity and total precipitation作为气象输入重新计算了CFWIS下的各个指标，以确保具有可比性

文章后续评估的重点实际上是比较GCMs驱动计算得到的CFWIS和ERA5驱动计算得到的CFWIS

## 模型评估
对于各个GCM计算得到的CFWIS指标，作者进行了评估
**评估的区域**：仅限于全球范围内被认为易受火灾影响的地区，具体包括 14 个 GFED 定义的火灾区域

**比较的对象**：将GCM的的历史模拟结果与1980年-2014年间相应的ERA5计算得到的CFWIS指标进行比较，并仅在火灾季节进行比较，火灾季节定义为：总过火面积超过1996年至2016年期间各月平均最大过火面积50%的月份

**评估采用的指标**
* 空间相关性，用于评估空间变异性的表征
* 均方根误差 (RMSE)，用于评估平均状态的表征和模型偏差程度
* 观测标准差比值，用于评估空间方差的表征。泰勒图用于可视化和量化模型间的相对性能，具体体现在每个模型重现每个 CFWIS 分量的均值、方差和空间变异性的能力上。

## 结果
### 结果1&2：多模型计算的FWI比较
这里分别比较了GEFF-ERA5的FWI产品，由ERA5计算的FWI，来自CMIP6各个GCM计算的FWI的均值三个产品，在空间格局和月度变化上的差异

这部分不细看了，展示一张空间格局比较的代表图
![PixPin_2026-11-05_11-11-54.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-11-05_11-11-54.png)

### 结果3 各个GCM之间性能的比较
评估以 ERA5 再分析数据为真实参考基准，针对七个 CFWIS 指数（FFMC、DMC、DC、ISI、BUI、FWI、DSR）的年/季节均值和第 90 百分位数（代表极端火险），通过三个关键统计量进行量化，并用泰勒图（Taylor diagrams）展示：
- 空间相关性（Spatial correlation）：衡量模型对火险空间分布格局的再现能力。
- 归一化均方根误差（Normalized RMSE）：衡量模拟均值状态与基准之间的偏差大小。
- 标准差比率（Ratio of standard deviation）：衡量模型对空间方差（离散程度）的刻画能力。

**发现1**：以CFWIS七个指数的年度90th分位数为例，16个GCM之间，在FFMC，SI，FWI，DSR这四个指标上不确定性较低，一致性较高。而对于DMC，DC， BUI这三个指标，各个GCM的不确定性较大，离散程度较大。
作者也比较了各个指标下，模型的性能差异，具体见原文
![PixPin_2026-11-05_11-27-54.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-11-05_11-27-54.png)

作者在 14 个 GFED 划分的火灾区域中，仅针对各区域的火灾季节（过火面积 > 50% 峰值的月份）进行了专项评估，并综合三个统计指标构建了模型性能排名矩阵

**发现2**：各个GCMs在不同区域性能差异较大，整体上GFDL-CM4、ACCESS-CM2和 MRI-ESM2-0 在大多数区域的排名比较靠前，但如果是区域性研究，建议仔细看论文哪个GCMS在该区域表现较佳
![PixPin_2026-11-05_12-10-57.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-11-05_12-10-57.png)

## 结论与讨论
作者最终基于每个GCM出现的次数（在前五中出现），给出了各 个CMIP6 气候模型在所有 7 个加拿大森林火险天气指数（CFWIS）以及 3×2 项统计指标（涵盖 seasonal mean 与 90th percentile 的相关性、RMSE、标准差比率）中，进入整体“表现最优（高 tercile/前五名）”与“表现最差（低 tercile/倒数五名）”的累计频次统计
![PixPin_2026-11-05_12-15-20.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-11-05_12-15-20.png)

文章的主要发现：
1. **集合平均的整体有效性**：在全球尺度上，CMIP6 多模型集合平均能够较好地重现CFWIS各组分的空间分布格局和变化趋势，这表明 GCM 总体上是理解未来气候变化下野火天气演变的重要工具。
2. **显著的区域和季节依赖性**：尽管全球表现尚可，但各个模型的模拟性能存在极强的区域和季节差异。例如，模型在澳大利亚和南半球非洲的偏差较小，但在北半球南美洲、东南亚等地普遍存在较大的高估。
3. **不同火险指标的不确定性分化**：不同火险天气指标（如 FFMC、DMC、DC、ISI、BUI、FWI、DSR）在模型间的一致性差异悬殊。其中，FFMC、ISI、FWI 和 DSR 的模型间不确定性相对较低，而 DMC、DC 和 BUI 的模型间离散度和不确定性显著更大。
4. **个体模型的表现差异与排名**：通过综合空间相关性、均方根误差（RMSE）及标准差比率等多项指标，研究发现 GFDL-CM4、ACCESS-CM2 和 MRI-ESM2-0 在大多数区域表现最佳（在前三分之一频次最高）
5. **谨慎进行模型选择的必要性**：研究强调，在开展具体的区域气候影响研究时，盲目依赖单一模型或简单的多模型平均可能会引入不切实际的偏差。因此，根据研究区域和特定火灾气象指标进行针对性的模型评估与选择，对于减少未来野火风险预测的不确定性非常重要。

## 总结
这篇文章参考价值还是蛮高，CMIP6下有多达50余个GCMs，这种全球尺度的气象数据往往数据量庞大，受限于计算资源的有限性，选择哪些GCMs不应该是一个主观性的判断，<u>这篇文章为采用CMIP6数据评估（全球/区域）未来火险变化采用哪些GCMs提供了很好的参考价值</u>。

此外，当采用CMIP6在其他领域应用时（比如水文圈，冰冻圈等），如果是采用有限的GCM进行分析（比如仅采用3-6个GCMs进行未来气候情景分析），如果能够在方法部分补充一些敏感性分析或已有的文献参考，以说明选用的GCMs具有广泛的气候敏感度跨度，相信能够让文章质量更加充实。
