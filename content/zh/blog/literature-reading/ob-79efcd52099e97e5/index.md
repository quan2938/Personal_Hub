{
  "title": "文献详读-不同气象因子主导美国南部大平原未来极端野火天气频率和燃烧概率",
  "date": "2026-09-07",
  "draft": false,
  "math": true,
  "obsidian_published": true,
  "translationKey": "southern-great-plains-fire-weather"
}

**场景描述**：分享一篇博主最近发表的文章，部分内容公开了处理代码，推文的撰写并非按照稿件行文结构，会在方法介绍后附上方法结果，以及最后进行了一些简要总结和讨论

---
## 主要观点：
1. 升温与湿度下降是未来极端火险天气发生频率增加的主要驱动因素
2. 风速是影响燃烧概率变化的最重要气象因子
3. 极端火险天气频率与燃烧概率受不同气象机制共同调控

引用：Zhang, Q., Yang, J., Fang, S., Desjardins, A., Yang, H., Jiao, X., Zou, C., 2026. Different meteorological drivers govern future extreme fire weather frequency and burn probability in the Southern Great Plains. Agricultural and Forest Meteorology 390, 111458. https://doi.org/10.1016/j.agrformet.2026.111458

## 研究区
![正文图1-研究区分布](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260907164807389.png)
研究区坐落在美国南部大平原，靠近Amarillo (a), Oklahoma City (b), San Antonio (c), and Dallas (d)，由2-3个Hydrologic Unit Code 10组成。面积大小约为37000ha左右
**按**：景观尺度的模拟，采用野火行为这一类模型不太适合进行大尺度模拟

## 数据与方法
### FARSITE模型
FARSITE是一个野火行为模型，主要输入包括静态燃料数据，地形数据，动态天气数据，火点数据
这个模型提供桌面软件版本和[命令行版本](https://www.alturassolutions.com/FB/FB_API.htm)，对于研究论文的话一般还是推荐用命令行版本进行模拟

### 景观和燃料数据
来自LANDFIRE 2022 dataset，这些数据都可以通过公开渠道下载，就不多介绍了

其中注意，FARSITE模型的一个局限性是飞火模拟能力较差，在LANDFIRE 2022 dataset数据集中，许多细小的道路会被FARSITE分类为不可燃，因此燃烧地图会被道路切割，如下图所示：
![PixPin_2026-09-07_17-02-22.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-09-07_17-02-22.png)
但是真实野火发生时候，火星经常是会跨过这些道路进行传播的

因此一个普遍的做法经常是把比较窄的道路，处理为和周围燃料相似的景观，而比较宽的道路，依然进行保留。论文中我是采用arcgis pro的nibble工具进行处理的，详见论文描述：
![PixPin_2026-09-07_17-06-08.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-09-07_17-06-08.png)

### 气象数据和时间降尺度
FARSITE模型要求小时级别的气象数据，而未来的气象数据大多是日分辨率，因此本文采用历史时期的NLDAS-2数据，对NEX-GDDP-CMIP6中CESM2, EC-Earth3, GFDL-ESM4, IPSL-CM6A-LR, MIROC6, and MPI-ESM1-2-HR六个ESMs的SSP2-4.5和SSP5-8.5情景数据进行时间上的统计降尺度，

这个降尺度简而言之就是将历史时期的天气变量的日内变化模式应用到未来气象数据，

**这个处理方法保留了 NEX-GDDP-CMIP6 数据中的日平均气象变量和日降水总量，因此保留了气候模型预测的未来日尺度气候变化信号；但同时它假设历史时期 NLDAS-2 数据中的次日尺度（sub-daily，如小时尺度）变化规律在未来气候条件下仍然适用**

论文中处理了四个研究区的数据，但是这个思路是可以扩展到更多数据，更大区域的。此外，注意这个方法需要只是一种统计学上时间的降尺度

这部分的处理代码已经公开在：[https://github.com/quan2938/CMIP6-NLDAS-weather-processing](https://github.com/quan2938/CMIP6-NLDAS-weather-processing)

**按**：这种时间降尺度的思路是有一个假设历史NLDAS-2资料中的小时尺度波动特征在未来不会发生变化的局限性的，投稿过程中也有审稿人对这个方法表示担忧，但也有指出这是一个“This is a practical solution”，考虑到这篇文章后续火险建模分析的重点不是主要依赖小时尺度波动的特征，也不是对未来气象数据的小时尺度分析，所以被认为是这篇文章可接受的一个局限性。
如果有想要采用这种思路生产未来数据的朋友建议在文章的最后指出一下结果解读时候的注意事项

### 燃烧指数的计算和识别极端野火天气（以及燃烧指数的验证）
采用NFDRS V4计算每日BI，定义历史时期的BI的95分位数作为识别极端野火天气的阈值，大于此阈值则为极端野火天气

这部分有一个重点是对BI和极端野火天气的验证

采用Program Analysis Fire-Occurrence Database数据集对BI和极端野火天气进行验证，以测试BI和极端野火天气对野火事件的捕捉能力

**测试BI对野火的捕捉能力**：把真实火灾当天的BI，和随机抽样的"普通日子"BI放一起比。如果BI真反映火险，火灾日的BI该系统性更高-用ROC/AUC衡量区分能力，1.0=完美区分，0.5=纯瞎猜

**测试极端野火天气对野火的捕捉能力：** 按定义，瞎猜的话只有5%的天数会落在95分位以上。但真实火灾里，落在这条线以上的比例远超5%——超出的倍数就是Lift，Lift越大，说明这条"极端天气"分界线越值得信。

以上两层，实际上是一个递进的关系，先说明BI指标的有效性，再说明基于BI划分出来的极端野火天气对于捕捉野火事件的有效性

说明了这两个指标的有效，后续极端野火天气频率变化的分析才有说服力，后续的基于极端野火天气池进行随机采样的野火风险建模才有说服力。

**按**：关于这个有关火险指数的验证的思路，这篇文章也能提供一个参考： [Performance of Fire Danger Indices and Their Utility in Predicting Future Wildfire Danger Over the Conterminous United States](https://agupubs.onlinelibrary.wiley.com/doi/full/10.1029/2023EF003823)
#### 验证结果
如下图所示，bi和extreme fire weather的验证效果都还不错，下图的图a，是筛选的野火面积大于1000acres野火进行验证的，AUC值为0.705
![正文图2-对BI以及极端野火天气的验证](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260908145714293.png)

补充材料中补充了对不同size的野火的验证，可以看到随着fire size的降低，AUC指标是逐渐降低的，这个和上述那篇有关火险验证的论文的观点也基本相似
![支撑材料图S2-不同fire size下的AUC值](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/FigureS2.png)
说明BI这个指标，对极端野火捕捉能力更强

### 模拟策略
简而言之就是在每个研究时期对应的极端野火天气池中，随机抽取一个24h的气象序列作为FARSITE的输入

火点设置为在研究区随机均匀步骤，燃烧概率计算为：该像素燃烧的次数/研究区所有火点的数量

总共实施了144个模拟组合，共包含820800次独立模拟
![PixPin_2026-09-07_18-18-20.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-09-07_18-18-20.png)
**按**：这个模拟是在工作站上采用大规模并行计算进行模拟的，模拟的数据量，工作量都不小

#### 模拟结果
FARSITE模型的输出包含多种数据格式，多以tif文件表示火线强度，到达时间，火焰高度等

下图展示的是一个燃烧概率的地图可以看到随着时间推移，燃烧概率是在不断增加的，并且在ssp585情景下更加明显，而这种增加，也伴随着较大的置信区间。
![正文图5-不同时期，情景下燃烧概率地图](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/Figure5.png)

![正文图4-不同时期，情景下四个研究区平均燃烧概率变化](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/Figure4.png)

### 统计分析
这里主要涉及到稿件中的
2.7. Quantifying the meteorological drivers of changes in extreme fire weather
2.8. Assessing the effect of meteorological variables on the changes in burn probability

2.7部分，简而言之就是：用二项逻辑回归，把"是否为极端火天气日"这个二元结果，跟5个标准化气象变量（气温、湿度、风速、太阳辐射、降水）以及城市/气候模式/情景协变量建立关系；再用每个变量的回归系数乘以其"未来-基准期"的标准化均值变化，把极端天气发生概率的预估变化拆解到各个气象驱动因子上，最后做多气候模式集合平均。

2.8部分，简而言之就是：用偏相关分析（先剔除其他气象变量的干扰，再看某个变量跟燃烧概率变化的"净"关联强弱），并用偏R²量化每个变量各自能解释多少燃烧概率变化的方差。

**按**：详见论文描述，其实这部分的分析，反而灵活度更高一些，不一定要采用某种特定方法

#### 2.7部分的结果-不同气象因子对极端野火天气的贡献
看下面两幅图
![正文图3-极端野火天气频率的时间趋势及气象因子贡献](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-09-08_15-10-04.png)

![支撑材料图S3-各个气象因子相对历史时期的变化](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/FigureS3.png)

可以发现，极端野火天气的频率在不断增加，<u>而引起极端野火天气增加的主要因素是温度的上升和相对湿度的下降</u>

这个发现基本和这篇来自ncc文章的结果相似：[Observed increases in extreme fire weather driven by atmospheric humidity and temperature](https://www.nature.com/articles/s41558-021-01224-1#auth-Piyush-Jain-Aff1)

该文章指出相对湿度的下降和温度的增加是导致全球极端野火天气增加的主要原因

不同的是ncc这篇文章用的是FWI作为识别极端野火天气的代理指标，而这篇稿件用的是BI，FWI主要是针对林地开发的野火危险指数，而BI则可以代表用于表征林地，草地，灌木等多种燃料类型

**按**：其实ncc这篇文章用的分析方法也不复杂，主要是 MK and pMK tests方法，也是比较常见的方法。

#### 2.8部分结果-不同气象因素对燃烧概率的贡献
这里主要用各个气象变量的变化和燃烧概率的变化，做一个偏相关分析，<u>发现风速的变化是影响燃烧概率变化的主要原因</u>
![正文图6-气象变量对燃烧概率的偏相关系数](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/figure6.png)

## 讨论
关于具体的结果，详见正文描述，这里主要总结一下做这个项目时候产生的一些讨论

1. 极端野火天气和燃烧概率在将来都不断增加，这并不意外，但这种增加的趋势也伴随着较大的不确定性，这主要是由于选择的ESMs在气象变量的预测上存在很大不确定性，各个ESM普遍认为温度将保持不断升温，但是相对湿度，风速，各ESMs之间的不确定性较大（尤其是风速），如果以后要利用未来气象预测发表高影响力文章，还是要建议多选几个ESMs，进行集合预测，并报告置信区间

2. 风速是影响燃烧概率的最主要原因，但这一前提是建立在极端野火天气情况下，因为强风会极大的促进野火蔓延。温度的增加和相对湿度的下降创造越来越多的极端野火天气，而风速则是这种极端野火天气下影响燃烧概率的主要因子，这是这篇稿件的一个比较新颖的叙事方式和观点

3. 研究燃烧概率这个主题，比单纯研究一些气象指标定义的各种“野火风险”要更深一层，燃料概率的输出依赖气象，地形，燃料等条件，即使燃烧概率的准确性高度依赖输入数据的准确性，燃烧概率在绝对值上也并不一定真实对应野火发生概率，但是它提供的相对信息依然是判断区域野火风险高低的重要考量（比如区域A燃烧概率相对比区域B要高），在业务上，这个对于房屋野火保险定价的参考价值更大

## 后记
记录一些这个项目的一些经验与教训

1. 虽然是一个小尺度研究，但是涉及的关键过程工作量都还是蛮大的，包括气象数据的处理，BI的计算，FARSITE的大规模模拟与后处理，然后是后续的统计分析。在做一个项目的时候，一定要注意及时清理和定期整理，项目完成以后进行归档，分享研究成果，促进同行交流

2. 写文章一定要避免夸大事实，同时也不能回避已有的局限性。学术性的论文行文还是要多注意表述方式，在引用前人研究的时候也不要囫囵吞枣式的解读，引用，不要过于拔高自己的研究分量而选择性的忽略已有的研究，这篇稿件一开始的框架和现在的框架差别很大，最初的框架有点过于强度风速对未来野火危险的影响，这种改变认知的观点很容易引起审稿人的质疑，尤其是这个领域的专业的专业审稿人。其中一个审稿人的评论从一开始由：“For all of these reasons, I am currently not convinced regarding the main conclusion of the paper.”转变为：“The authors have done incredible work for a revision. All my comments have been well addressed”也是很好哭了

3. 文章的局限性不要刻意回避，对于很多模拟性，预测性的工作，局限性是很难避免的，对于这些局限性，可以表述为“结果解读时的注意事项”之类的表达。对于大多数学术论文，不要期待靠它解决领域内的重大问题，舞台需要恰当的机遇，长久的耐心和点滴的积累，“could be a meaningful contribution to the literature”也是一个不错的产出

4. 推文和稿件如有帮助，请各位大佬们多多引用，有关FARSITE模型，BI的计算，BI的验证以及与野火科学相关的问题，欢迎各位同仁交流合作😀
