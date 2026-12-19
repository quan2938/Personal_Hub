{
  "title": "地学方法-如何根据NDVI和地表植被类型计算NPP，AGB 地上生物量？",
  "date": "2025-08-07",
  "draft": false,
  "math": true,
  "obsidian_published": true
}



**使用场景**：标题有一点点标题党，所谓的地表Cover类型，指的是不同植被的类型，本文中，指的是牧场（草地）上不同草地（或灌木等）的类型，所以本文方法严格上是针对草地来的，不过我觉得计算其他区域的NPP和AGB或许也可以借鉴

因为最近在寻找一些草地地上生物量（AGB）数据，看到一篇不错的文献：*Annual and 16-day rangeland production estimates for the western United States*生产了美国西部1986-2019年30m分辨率的牧场（草地）16天/年度地上生物量的产品，其中的方法部分还蛮值得学习的，主力就是根据NDVI数据和PFT数据（代表草地类型数据）计算得到草地每16天/年度NPP和AGB数据

**以下仅针对该文的方法部分进行记录：**

---
## 输入数据

**NDVI**
主力数据是16天连续的ndvi数据，具体来自这么几个卫星产品：
“We produced spatially contiguous 16-day  Landsat NDVI composites (Robinson et al., 2017) using **Landsat 5 TM, 7 ETM+, and 8 OLI  surface reflectance** (Vermote et al., 2016) from 1986-2019 across Western U.S. rangelands  (Reeves and Mitchell, 2011).”
不过好像作者在这里直接使用的是现成的产品，并参考的这篇[论文](https://www.mdpi.com/2072-4292/9/8/863)，而这篇论文生产的数据，直接提供了一个[网页](https://ndvi.ntsg.umt.edu/)供数据下载

另外我查询了一下，这个数据的分辨率是30m

**PFT cover dataset**
PFT也就是植被功能类型（Plant Functional Types ，PFT），这个应该是个栅格产品，代表一年生草本植物，多年生草本植物等（参见论文Introduction, para. 2），我查了一下这个数据集的时间范围为：1984-2019年，空间范围应该是美国西部牧场，空间分辨率为30m，这里是使用的一个现成的数据集，这里是[下载链接](https://rangelands.app/products/#cover)

这个数据在gee上也可以直接获取，因为在后面方法部分会重点用到这个PFT，我稍微研究了一下
```java
var vegCover = ee.ImageCollection("projects/rap-data-365417/assets/vegetation-cover-v3");
print('Vegetation Cover Dataset:', vegCover);
var sampleImage = vegCover.first();
print('Bands in the dataset:', sampleImage.bandNames());
var resolution = sampleImage.projection().nominalScale();
print('Resolution (meters):', resolution);


var vegCover = ee.ImageCollection("projects/rap-data-365417/assets/vegetation-cover-v3");
var vegImage = vegCover.filterDate('2019-01-01', '2019-12-31').first();
var afgBand = vegImage.select('AFG');
Map.centerObject(vegImage, 6);
Map.addLayer(afgBand, {min: 0, max: 100, palette: ['lightyellow', 'green', 'darkgreen']}, 'Annual Forbs and Grasses (AFG)');

```
代码输出如下：
![Clip_2024-10-28_10-38-34.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410281038493.png)


**Specific PFT’s biophysical properties**
这个作者是简要交代了一下（参见论文Net primary production partitioning部分，para. 2），即特定的PFT生物物理性质，并给了一个参考文献，我猜想估计是代表某类植被类型的各项理化特征的参数，这类参数一般都较为固定，我估计这个是随后要用的MOD17 NPP model中的一个输入参数，没有细究了

**daily GRIDMET meteorology**
这个比较熟悉了，GRIDMET是一个气象数据集，提供温度、降水、巴拉巴拉很多气象参数，可以谷歌查询一下，下载起来也很方便，作者也就在文中提了一句

## 具体步骤
### 1.合成连续的16天分辨率的NDVI产品
使用了这么几个卫星产品：Landsat 5 TM, 7 ETM+, and 8 OLI  surface reflectance，时间段为1986-2019，研究区为美国西部牧场
这里是数据[下载链接](https://ndvi.ntsg.umt.edu/)
### 2. 根据PFT分解NDVI
只懂一点像元分解的皮毛，这部分没有完全看懂，但是大意是根据PFT来对NDVI进行分解，这样的话，在用一个NDVI像元内，不同PFT也具备不同的NDVI值了

一开始我还以为PFT或者NDVI的像元大小不一致，考证了一下发现都是30m，而后又发现PFT具有多个波段，这个波段代表的是**覆盖率**，

所以实际上，像元分解应该是是这么一个场景（不保真，我猜的），如下图：
![Clip_2024-10-28_11-52-02.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410281152294.png)


上图中，PFT_BGR, PFT_AFG代表PFT这个数据集的不同cover类型，参见前文数据介绍部分

关于这个分解过程，作者参考的[这篇文章](https://www.mdpi.com/2072-4292/11/12/1427)详细介绍了实现过程，下图是一个概述，具体看文献吧
![Clip_2024-10-28_10-55-06.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410281055050.png)

回到本文，“we disaggregated pixel level NDVI using linear mixing theory to its sub-pixel PFT  components.”
作者使用“线性混合理论”进行分解，具体不细究了，看个大概吧
1. 计算每种PFT在NDVI像元内的比重，这个用来进行加权
2. 同时结合了各个区域PFT的季节性特征（物候特征），这个也用来进行加权
3. 确保特定 PFT 归一化差异植被指数值的平均值等同于混合像元归一化差异植被指数，“the  mean of the PFT specific NDVI values equate to the mixed pixel NDVI”
4. 然后构建了一个超定线性方程组（即方程数多于未知数的系统）来为每个 PFT 计算 NDVI 值（画外音：不是，这啥玩意）

**按**：不是，各个区域PFT的季节性特征怎么获取的？超定线性方程组怎么构建的？不细究了，目前还用不到，过吧（作者给出的参考文献，给出了详细的过程，我这里就不细看了，但感觉这种分解方法，应该是那种“经典方法”，看上去没有多少花里胡哨的样子）

### 使用MOD17 NPP计算
使用线性插值方法，根据16天分辨率的NDVI得到了每日的NDVI，然后根据daily PFT NDVI values, daily GRIDMET meteorology (Abatzoglou, 2013), and  the specific PFT’s biophysical properties计算每种PFT的NPP

计算的方法是采用MOD17 NPP model，作者也没详细介绍，也没细看了

然后将npp的估计值×PFT的覆盖率，得到每个像素每天的总碳克数（g C m-2 day-1），然后每个数值相加得到16天分辨率和每年的数值

### 将NPP转换为地上生物量
具体步骤如下
1. fANPP是一个把NPP分配给地上NPP的比例，这个比例是的主要参考依据是MAT（年平均温度）
2. 而地上部分的NPP=fANPP × NPP
3. 而后，再根据的植被碳含量为47.5%，将ANPP转换为生物量，也就是说，Biomass(kg ha-1 or lbs acre-1) × 47.5% = ANPP (g C m-2 16 days-1)
	这里还是先明确一下，原文提到的“47.5% carbon conten”这个carbon conten，在文中指的应该就是ANPP
4. 经过以上，就得到了单位面积上的Biomass

把原文也贴上来，便于考证，如下：
![Clip_2024-10-28_15-13-46.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410281513242.png)

**按**：原文中这个公式1和2给的常数的参考价值很大，

### 对fANPP公式的勘误
**重要发现**
这个公式1好像有点问题，举个栗子，假如如果代入MAT等于15℃的话，fANPP是等于2.106，这个值是个百分数不应该大于1的！

特地查阅参考文献，公式出处如图：
![Clip_2024-10-28_16-57-08.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410281657453.png)


但是实际上，应该是是这样的：
![Clip_2024-10-28_16-28-10.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410281628716.png)
**正确的fANPP公式应该是**

fANPP = 0.0129 * MT +0.171

所以作者的公式1，应该是少写了一个0的，这篇文章被引超过78次了，丢脸丢大发了^ _ ^,引以为戒，引以为戒

这个公式实际上是根据站点数据拟合出来的（见上图），根据不同站点选择不同拟合参数可能会更好一点，不细究了，可以具体看这篇[参考文献](https://nph.onlinelibrary.wiley.com/?skip=true)

### 数据比较
关于数据的下载，这里是[链接](https://rangelands.app/)
很清晰的展示了数据下载方式：
![Clip_2024-10-28_17-00-46.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410281701861.png)

数据的比较部分就不细看了，直接看图吧，没怎么仔细看验证部分hhh

图2计算的是本文的产品，和16591份国家资源清单（NRI，应该类似于那种实地调查的产品吧）之间的关系
![Clip_2024-10-28_16-44-16.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410281644894.png)


图3计算的是本文产品和其他产品的比较
ps：其他产品在分辨率等细节上和本文有差异
![Clip_2024-10-28_16-44-34.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410281644703.png)

**后记**
这篇文章虽然发表的期刊一般*Rangeland Ecology & Management*，中科院三区期刊，影响因子也不过2.4，放在国内几乎怕是没人看几眼

文章用的一些主力产品，算法等，其实大多数也不是作者开发的，但都是“好用”的，全文下来工作量也不小，也得到了比较好的产品，并且公开在线发布，也可以直接GEE调用，这种工作再稍微加工一下，放在国内少说至少也得个1区/top起投了，此外，全文用到的一些主力数据下载起来也十分方便，老外这种制度上的包容性，开放性让人感叹，赞叹

最后总结一下全文的思路，本文是针对牧场（草地）来的
1. 根据遥感影像得到16天分辨率NDVI
2. 根据不同的cover类型（也就是文中的PFT），在像元上对ndvi进行像元分解，得到每个cover类型上的ndvi（这个是重点）
3. 根据处理得到的ndvi，辅助气象数据等，采用MOD17 NPP model计算NPP，这个MOD17 NPP model作者压根没介绍，应该是个比较成熟的方法
4. 然后将npp用两个公式转换为地上生物量

这个思路是可以进行借鉴的，假如要在其他地区，比如森林区域，沿海区域等，主要是要解决这么几个问题
1. 不同的cover类型如何确定？本文是有一个现成的PFT数据集，划分了不同草地类型，在其他区域也可以自己做？比如自己点云数据去构建？
2. npp转换生物量的公式，本文公式是针对草地的，森林区域肯定参数不一样了，这个公式的要重新定义一下
3. 思路借鉴一下，再加点工作量，在其中某几步创新一下，paper不就来了吗，还能发更好的（手动狗头）


