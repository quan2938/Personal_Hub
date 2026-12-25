{
  "title": "地学方法-Fire Weather Index（FWI）指数计算",
  "date": "2025-08-07",
  "draft": false,
  "math": true,
  "obsidian_published": true,
  "translationKey": "fwi-calculation"
}

**场景描述**：实验过程中可能会用到的一个指数，GitHup上有一个开源代码包，花了两天时间研究一些，还蛮简单的，可以学习一下，能多一些分析问题的角度

---
## FWI指数的介绍
FWI全称为Fire Weather Index，关于指数的具体含义，可以直接知网，谷歌学术搜索关键词，找到相关文献去详细了解，可以理解为一个**一个广泛使用的，用于表示火灾风险的指数**，我这里就不赘述了

GitHup关于计算FWI地址：[https://github.com/buckinha/pyfwi](https://github.com/buckinha/pyfwi)

**按：安装前建议读一下readme文件，里面详细介绍了怎么使用**

根据Githup项目介绍，简而言之，只需要根据温度、相对湿度、降水、风速即可计算FWI以及相关的5个子指标，还是蛮简单的

## 安装pyFWI包
### 安装前修改一下FWIUnitTest.py
如下图所示：
![PixPin_2026-12-25_00-40-53.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-12-25_00-40-53.png)

### 安装过程
不赘述了，注意我是安装在某个conda环境下的，这个步骤可有可无，但一般建议用不同环境去管理项目的python包

具体看图
![Clip_2024-10-02_14-28-39.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410021428490.png)

## 测试是否安装成功
### 方法1
![Clip_2024-10-02_14-33-41.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410021433717.png)

### 方法2
![Clip_2024-10-02_14-36-07.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410021436312.png)

## 计算FWI指数
以测试数据为例，介绍怎么使用这个包
### 以Command Line方式执行
我这里是在Anaconda Powershell Prompt这个命令行界面执行的

![Clip_2024-10-06_16-18-15.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410061618342.png)

### 在IDL执行
用python以来一直用的是spyder，所以在也测试了一下通过spyder执行代码

在FWI.py程序下方的调用，直接指定一下csv地址即可，如下图所示：
![Clip_2024-10-06_16-52-10.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410061652668.png)

## 对比计算结果
对比了和MesoWest Alaska Fire & Fuels 这个网站（https://akff.mesowest.org/tools/fwi/）的在线计算结果

代码计算的结果和网页结果是吻合的
![Clip_2024-10-06_15-56-08.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410061556361.png)

## 注意事项
### 关于输入单位
如下，code中明确介绍了输入的数据单位和数据时间，一般要求都是当天12点的数据
![Clip_2024-10-06_17-01-17.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410061701206.png)

但实际上，考虑到数据可用性，不少论文用到其实是当天的均值/极值等,
比如：Global wildland fire season severity in the 21st century文章中，P56 第二段提到了用的是NCEP再分析资料的日均值数据

比如：Climate change is increasing the likelihood of extreme autumn wildfire conditions across California文章中，数据与方法部分的第二段，提到了：using maximum temperature, minimum relative humidity, wind speed, and precipitation), irrespective of fuel type and abundance

按：把论文也贴上来，方便找证据（引用）hhh

### 关于一些初始值
设置方法如下，直接修改csv文档即可
![Clip_2024-10-06_17-21-48.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410061722646.png)


**后记**：
1. 关于这个FWI，其实能做的文章其实也不少，上文中提到了那两篇论文，一些分析角度可以借鉴一下
2. 据我了解FWI计算过程中，是没有考虑到燃料，土壤湿度等信息的，和BI（burn index）的计算差别还蛮大的
