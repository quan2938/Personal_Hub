{
  "title": "论文快报-气象预测数据集怎么使用？亚洲大气河对气象预测数据处理实例",
  "date": "2026-09-28",
  "draft": false,
  "math": true,
  "obsidian_published": true,
  "translationKey": "asian-atmospheric-rivers"
}

**场景描述**：分析一篇最近阅读的论文：“人为造成的气候变暖预计将使大气河流转向人口稠密的亚洲地区”，这篇推文仅关注该论文里面，对气象预测数据是怎么处理的，未来做一些“气候变化-地学反馈”的工作的时候，可以参考这篇论文里面的处理方法

---
文章引用：Liang, J., Collins, M., Pan, Z. et al. Anthropogenic warming is projected to divert atmospheric rivers toward densely populated Asia. Commun Earth Environ (2026). https://doi.org/10.1038/s43247-026-04075-w

**采用的气候数据**：如下，采用了6个不同的ESMs（地球系统模式）数据，分辨率大致为20-50km，并且是在ssp585情景下模拟
![PixPin_2026-09-28_13-24-13.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-09-28_13-24-13.png)

**使用的气象变量**：zonal wind，meridional wind，specific humidity，temperature

**历史时期和未来时期的界定**：用的是两个30年窗口，Present-day：1981–2010，Future：2021–2050

## 如何说明气候预测的可信
使用CMIP这些气象预测数据，我们通常就是把这些数据下载下来以后，进行一些统计分析，或者作为一些模式/模型的输入，得到分析的结果

但常有的一个担忧是，这些气象预测数据在多大程度上可信，如何打消审稿人/读者对这些预测性工作的担忧，看看这篇文章是怎么做的

作者拿了两套再分析资料，在历史时期同样识别“Atmospheric rivers（AR）”然后在历史时期基础上做validation，使用的再分析资料如下：
- ERA5：0.25° × 0.25°
- MERRA-2：0.625° × 0.5°

1. 作者验证了AR frequency climatology，用 ERA5 和 MERRA-2 作为参考，比较 LR-AGCM 和 HR-AGCM 的 present-day AR frequency. Supplementary Fig. S1 里，a、b 是 MERRA-2 和 ERA5，c、d 是低分辨率和高分辨率模型 ensemble mean，e、f 则直接画模型相对两个 reanalysis 平均场的 absolute bias，如下图
![](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-09-28_13-59-41.png)

2. 比较了 ERA5、LR-AGCM、HR-AGCM 的 850 hPa 风场和 vertically integrated water content，如下图：
![PixPin_2026-09-28_14-03-02.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-09-28_14-03-02.png)

3. 比较AR-associated precipitation，Section S2 和 Fig. S9–S13 里有比较这部分，不细看了

## 总结
文章其他部分具体没有细看，主要关注的是作者如何使用来自CMIP6的各个ESMs和如何去做验证，总结这么几点：
1. 使用未来气候数据进行现象预测，需要进行validation，考虑到数据的可用性，validation一般都是在历史阶段进行
2. 采用其他辅助数据，采用相同的方法识别某种现象，与气象预测数据集中，历史时期识别到的这个现象进行比较，说明在历史时期这种现象是具有说服力的，然后推广到未来时期
3. 有必要使用多个ESMs进行集合预报（ensemble）
4. validation阶段尽量做扎实全面一点，作者validation阶段的附图就有十几张，这也常常是审稿人的攻击点，要较好的说明预测的这个现象在未来是可靠的
5. 气象因子与各种地球现象息息相关，许多数据处理，实验设计都具有一定普适性，多看看其他领域的如何使用这些数据可以提供很好的经验

