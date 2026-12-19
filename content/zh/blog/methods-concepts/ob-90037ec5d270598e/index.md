{
  "title": "地学方法-ROC曲线和AUC",
  "date": "2025-10-22",
  "draft": false,
  "math": true,
  "obsidian_published": true
}



**场景描述**：ROC曲线在地学中经常被用于风险评估，模型性能检测等场景，详细介绍了ROC(Receiver operating characteristic curve)曲线的计算原理，AUC评价指标，推荐阅读

笔记是观看的油管上的教程视频整理的，这里是[原始链接](https://www.youtube.com/watch?v=4jRBRDbJemM)
## ROC曲线的绘制原理&AUC
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251022191038813.png)

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251022191048627.png)

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251022191057922.png)

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251022191107042.png)

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251022191117905.png)

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251022191131131.png)

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251022191141496.png)

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251022191150491.png)

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251022191223711.png)


![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251022191210398.png)

*  AUC代表的是曲线下面积，如果曲线下面积越大，这样就能说明这个回归曲线选择的阈值越优，回归（拟合）性能越好
* AUC值越高，性能越好

## 地学应用中的ROC
应用场景应该很多，比如
* ROC曲线上，不同阈值的分类性能
* 根据ROC曲线的AUC值判断回归（拟合）性能
这些点应该都能找到很多应用场景，这里主要是了解一下ROC的计算原理和AUC的计算，不发散了

贴一个看到在火灾检测中的应用场景

文章链接：[A Global Probability-Of-Fire (PoF) Forecast](https://agupubs.onlinelibrary.wiley.com/doi/full/10.1029/2023GL107929)
下图中，就计算了不同模型性能的ROC曲线，AUC指标
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20251022192033796.png)

