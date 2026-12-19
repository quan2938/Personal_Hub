{
  "title": "地学工具-在Arcgis Pro上使用LandTrendr算法分析长时序森林影像的扰动",
  "date": "2025-08-07",
  "draft": false,
  "math": true,
  "obsidian_published": true
}

**场景描述**：这份笔记是在上Advanced GIS: Resource Management Applications这门课程的时候，关于Remote Sensing部分的一个课堂实验，基于Arcgis Pro完成的，有很多值得记录学习的一些知识，所以记录了一下

**教程的目的是针对时序森林影像，采用LandTrendr算法，进行单像素时序分析、监测第一次扰动发生的时间、创建扰动后恢复时间地图、趋势分类等**

关于教程的具体步骤和数据，点击链接可以直接找到，所以关于具体怎么实现的就不赘述了，以下更多的记录的是一些学习过程中的碎碎念和一些软件使用的笔记，之前国内一直使用Arcgis，第一次接触Arcgis pro，写这个笔记也能加深自己的使用印象

教程链接：https://learn.arcgis.com/en/projects/monitor-forest-change-over-time/

---
#### 关于CRF数据格式
教程中提到的一个“[multidimensional raster stored in the CRF format](https://pro.arcgis.com/en/pro-app/2.9/help/data/imagery/an-overview-of-multidimensional-raster-data.htm).”

关于这个CRF格式，这是一种多维数据的存储格式，是由esri公司开发的，就如同“Oceanographic data is often stored in netCDF format (.nc file), weather data in GRIB format, and NASA often uses HDF format to store scientific data.”一样

看来这个多维数据的存储方式，主流的格式就是nc, grib, hdf, crf这么几种数据格式，这grib数据格式，在WRF-Chem安装过程中有提到，其中WPS中一个ungrid.exe程序就是用来解压下载到的grib数据的

#### 计算NBR指数
NBR: Normalized Burn Ratio，被称为归一化燃烧比率，通常用于检测森林燃烧状况，可以区分健康的森林和受到燃烧后被干扰的森林。

操作过程如下，简单
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202402211606429.png)
按：arcgis pro里光指数就直接集成了二十多种指数计算在里面了，比arcmap方便多了

#### 单像素时序分析（LandTrendr，CCDC）
如图所示，可以直接选择LandTrendr或者CCDC算法进行单像素的时序分析
![](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202402211702424.png)

在下方的窗口可以直接看到拟合的结果，分段拟合的起始时间点，分段拟合的斜率与斜距，
右边窗口可以对拟合参数，横纵坐标，格式等进行调整

同时数据也可以支持导出为csv格式

按：
1. 对于整幅遥感影像来说，单像素的分析应用场景并不是很多，但是也可以用来做一些测试工作
2. 在时序分析中，这种单像素分析也可以作为一种代表性的样本点，以图表的形式来说明一种趋势变化类型，
	* 接上条，有时候把单像素附近的值均值处理一下，取代表性地区进行时序分析也是一个idea

#### 整幅影像的时序分析
使用这个Analyze Changes Using LandTrendr工具进行分析，耗时10min左右
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202402260922155.png)

![Clip_2024-02-26_09-34-09.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202402260934930.png)

#### 检测森林第一次扰动发生的时间
![Clip_2024-02-26_10-07-16.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202402261007061.png)

##### 统计分析（邻近像元填充）
教程里面有这么一个步骤，是在Raster Functions pane — Statistical这个模块
但是我感觉这个步骤实际做的就是一个 邻近像元填充 的步骤
因为这个步骤的是根据邻近像元对Nodata值进行填充
![Clip_2024-02-26_11-20-47.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202402261120811.png)

教程参数设置如下
这里主要注意，要勾选 only fill NoDate pixels，以后填充邻近像元，记得是在Statistical
**按：这个填充Nodata工具藏在Statistical里，刚接触Arcgis Pro的话还真发现不了**
![Clip_2024-02-26_11-23-25.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202402261123341.png)

Statistical前后对比
![Clip_2024-02-26_11-16-50.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202402261116202.png)

**按：这个步骤，感觉也不一定是非得要进行的一个步骤，学习一下倒是不错**

#### 创建森林经过扰动后的恢复时间地图
教程这部分操作比较简单，因为事先已经提供好了一个创建好的工具箱了

我猜这个工具箱应该是用地理模型构建器创建的，我这里不详细了解了，有兴趣的可以直接在这个[链接](https://learn.arcgis.com/en/projects/monitor-forest-change-over-time/)中搜索“Create a forest recovery map”，跳到这一部分开始看

以下是输出图
![Clip_2024-02-26_15-07-37.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202402261507331.png)

#### 对森林变化进行分类
这里教程是分为
1. Examine the change analysis raster
2. Examine the classification scheme file
3. Review and collect training samples
4. Perform classification
这么几个步骤进行的，整个过程稍微繁琐一点，但其实总体来看也是一个“采样-分类”的过程，简要记录一下
##### 检查变化分析栅格
对应上面的第1步，这个翻译过来怪怪的，这个环节起到的作用感觉是一个便于分类前检查的作用，教程中将森林类型分为
* Healthy forest
* Disturbance
* Recovery
以上三种类型，
![Clip_2024-02-26_15-23-32.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202402261523696.png)
使用的是slope, fitted_value, change_magnitude三个指标作为波段信息来进行分类的

##### 检查分类方案文件
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202402261640068.png)
这个步骤，应该是是用来确定分类方案的，教程中分为了3类，如果要自己自定义一些方案，应该是在这个步骤进行设置

##### 检查和采集训练样本
首先改变一下显示方式
![Clip_2024-02-26_16-51-25.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202402261651769.png)

![Clip_2024-02-26_16-53-24.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202402261653134.png)

##### 执行分类与分类统计
进行分类
![Clip_2024-02-26_16-56-06.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202402261656714.png)

分类后统计
![Clip_2024-02-26_16-58-19.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202402261658790.png)

可以对统计图表进行设置
![Clip_2024-02-26_17-00-46.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202402261701151.png)

#### 总结
经过以上教程的实践，总结一下通过这个案例可以完成单不限于以下几个分析内容
1. 针对单像素进行时序分析与作图
2. 检测第一次干扰发生的时间
3. 创建森林恢复时间地图
4. 对森林变化类型进行分类
 
 除此之外，应该远不止这些分析功能，可以自己探索
 1. 像第x次干扰发生的时间，强度等一些其他分析指标，应该可以通过软件中的一些参数选择和设置来得到一些分析的结果，我对这个算法了解得不多，就不细致研究了
 2. 这里还只是采用的LandTrendr算法进行变化检测的，探索一下CCDC算法，应该还能从不同的维度展示更多的分析结果，比如在森林变化类型上，这里就只分为了3类（健康，扰动，恢复），我之前用的BFAST算法的一个函数包则是可以根据趋势变化类型进行分类，CCDC算法可能也有一些类似功能或者新的角度
 3. 老美还是强大，主流的算法早就集成在Arcgis pro上了，而国内好多课程和实验都还是在讲Arcgis，而Esri早就停止对Arcgis的后续更新了，这太糟糕了
 4. 以后全面转战Arcgis pro，这才是新一代的地学分析利器，yyds
