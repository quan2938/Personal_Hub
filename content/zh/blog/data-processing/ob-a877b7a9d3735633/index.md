{
  "title": "数据处理-根据矢量&栅格数据填充",
  "date": "2025-08-07",
  "draft": false,
  "math": true,
  "obsidian_published": true
}

**场景描述**：我现在有一个道路的shp（以下简称road）和土地覆盖的tif文件(以下简称lc)，我想要在道路经过相对应的lc的区域，把lc上面的道路类型去除，然后用周围的临近像素给填充进去

**案例描述**：如下图，有这个需求是因为在进行farsite野火模拟的时候，模拟出来的结果一直被road给分割了，潜在的原因是由于这个fuel data (燃料数据)分辨率是30m，在这个尺度上，野火的空间扩散会被road给分割开来（内心os：这老美的公路长得跟棋盘一样的）
但由于分辨率的限制，哪怕是一些比较窄的road，fuel data数据也会将其采样为30m，但实际上，对于这些很窄的road，野火是很容易扩散过去的（尤其是极端天气情况下），所以如果不对原始的fuel data数据的road数据进行预处理，模拟结果肯定是不准确的。
所以这里想到的一个办法就是，将一些比较窄的road，直接用周围的fuel data类型将其替换掉（因为实际情况下，野火是非常容易“跨”过这些窄路的），所以就产生了我最开始的那个需求
![Clip_2024-05-09_15-21-42.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202405091521787.png)


其实是一个很简单的需求，一开始的思路就是把road的矢量转为栅格，然后利用arcgis pro的栅格计算器，通过对两个栅格文件，进行一些设空值，条件判断等操作，互相填充一下就行了，结果折腾了几个小时死活弄不出来，用个栅格计算器都老是报错，后面又找了一些python方法和R的Terra包来做，愣是没整明白，被一个mini mini mini的小小小问题气到咆哮！

> [!NOTE] 值得记录的点
> 在R里面用terra包来处理过程中，其中的关键是用到`filled <- focal(mask, fun=mean, na.rm=TRUE, w=3)` focal函数，采用邻近像元3×3窗口的mean值来进行填充，
> 
> 但是这里带来的问题是，如果用mean值，会把lc数据处理为浮点型数据，这样得到的处理结果就会有点奇怪，因为原始的lc文件是每一个整型数字对应一类土地利用类型的，采用mean显然不行  
> 
> 后面想到的办法是计算每个窗口内的 众数 ，在窗口内，用出现频率最高的那个土地利用类型替代road，但是这个计算效率比较低，并且在一些道路比较密集的小区域，预期效果有限

**以下是解决过程**

# 第一步，把矢量转为栅格
把矢量转为栅格，使用Feature to raster工具，把矢量转为栅格
**注意：**
 有的时候需要转换一下坐标系，
 ![Clip_2024-05-08_16-38-28.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202405081638510.png)
上图中，这个cell size非常小，就是因为这是输入数据是地理坐标系，一般来说，这种非常小的数值，都是因为采用的是地理坐标系（以度为单位）的缘故

另外建议可以在矢量里面<u>提前添加字段</u>，并确保这个字段有同一值，然后在上图中选择这个新增加的field字段，这样就没必要针对输出的栅格，再去处理为一个相同的值了

在这个步骤确保：
1. road和lc的坐标系一致
2. cell size一致

（ps，其实cell size不一致也没关系，后面代码里设置一下即可）

# 利用Arcpy来实现
现在我的road数据名称为：Norman_minroad （所有的值已经为1）
我的lc名称为：normal_fueldata_fuelmodel.tif

1. 导入库，并读取数据
``` python
from arcpy.sa import *
from arcpy import env

fuelmodel = Raster('normal_fueldata_fuelmodel.tif')
road = Raster('Feature_Road2')
road = road * 1 # 其实没必要了，因为值已经为1，但这是一个比较好的编程习惯，所以保留了
```

2. 通过env，设置范围和像元大小
```
env.extent = fuelmodel
env.cellsieze = fuelmode
```
以上这个步骤非常重要，要确保范围和像元大小一致。

实际上，在arcgis系列软件处理地理数据的过程中，许多的报错就是因为或extent、或cellsize，或project不一致导致的，通过采用arcpy来处理能够很好的避免这个问题，非常简洁方便！

注意：我猜想project应该也是要求一致的，因为的两个数据的project已经一致了，因此这里没有进行设置了，如果要进行投影转换，采用`arcpy.Project_management`函数应该是可以进行投影转换的

3. 设置掩膜：
``` python
mask1 = SetNull(fuelmodel < 92, 1)
```
上述中，fuelmode < 92 指的就是lc文件里面的road（含urban）的区域，通过这么一操作

mask1得到的结果是road的区域全部为空值，非road的区域全部为1



4.采用Nibble
``` python
fuelmodel_nourban = Nibble(fuelmodel, mask1)
```
那么此时，road的区域，已经全部采用Nibble的方法，用最邻近的象元代替了

此时得到的数据，fuelmodel_nourban数据上已经不含有任何的road和urban了，这些urban和road都已经被邻近像素填充了

这显然是不行的，因为urban我还是需要的，但是road我却不需要了

5.

``` python
from arcpy.sa import *
from arcpy import env

fuelmodel = Raster('normal_fueldata_fuelmodel.tif')
env.extent = fuelmodel
env.cellSize = fuelmodel

road = Raster('Feature_Road2')
road1 = road * 1

mask1 = SetNull(fuelmodel < 92, 1)
fuelmodel_nourban = Nibble(fuelmodel, mask1)
fuelmodel_nourban.save(r"E:\EX\FarSite_Simulations\Farsite_Geodatabase\temp\fuelmodel_nourban.tif")

fuelmodel_new = Con(IsNull(road1) , fuelmodel, fuelmodel_nourban)
fuelmodel_new.save(r"E:\EX\FarSite_Simulations\Farsite_Geodatabase\temp\fuelmodel_new.tif")
```
研究一下上面那段代码

首先是先给road区域，全部设置为1，
这样得到了一个road的数据，并且值都为1，因为一开始已经指定好extent和cellsize了，所以得到的新的road也是30m

然后设置一个mask，fuel model小于92（urban）的，全部设置为空值，也就是说urban（含road）以外的区域，全部都设置为1了，而原来的urban，全部变为了空值

参考资料：[https://www.youtube.com/watch?v=kXJXgp4MgIA](https://www.youtube.com/watch?v=kXJXgp4MgIA)

```python
from arcpy.sa import *
fuelmodel = Raster('normal_fueldata_fuelmodel.tif')
from arcpy import env
env.extent = fuelmodel
road = Raster('Feature_Road2')
env.cellSzie = 30
Traceback (most recent call last):
  File "<string>", line 1, in <module>
AttributeError: 'GPEnvironment' object has no attribute 'cellSzie'
env.cellSize = fuelmodel
road1 = road * 1
mask1 = Con(fuelmodel == 91, 1, 0)
mask2 = Con(mask1 == 0, 1)
mask1 = Con(fuelmodel <> 91, 1)
  File "<string>", line 1
    mask1 = Con(fuelmodel <> 91, 1)
                          ^
SyntaxError: invalid syntax
mask1 = Con(fuelmodel != 91, 1)
mask1 = SetNull(fuelmodel > 92, 1)
mask1 = SetNull(fuelmodel < 92, 1)
fuelmodel_nourban = Nibble(fuelmodel, mask1)
fuelmodel_nourban.save(r"E:\EX\FarSite_Simulations\Farsite_Geodatabase\temp\fuelmodel_nourban.tif")
fuelmodel_new = Con(IsNull(road1 ) , fuelmodel, fuelmodel_nourban)
fuelmodel_new.save(r"E:\EX\FarSite_Simulations\Farsite_Geodatabase\temp\fuelmodel_new.tif")
```


