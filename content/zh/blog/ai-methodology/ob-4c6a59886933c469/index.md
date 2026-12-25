{
  "title": "元技能-Total Commander科研工作流第一弹-用面板布局告别反复点文件夹",
  "date": "2026-11-19",
  "draft": false,
  "math": true,
  "obsidian_published": true,
  "translationKey": "total-commander-tab-layout"
}

**场景描述**：Total Commander(TC)是一款功能极其强大的文件管理器，主要用于替代 Windows 系统自带的“文件资源管理器"，日常文件管理中，常常需要在几个项目之间来回切换，写论文要打开稿件和图表文件夹，跑数据时候要打开数据文件夹和输出文件夹。每次切换都要在层层文件夹里重新点开，既耗时又容易打断思路。本文介绍如何把每个项目需要的文件夹组合保存成一套面板布局，之后只需点一个按钮即可快速切换

**按**：关于TC这款软件的主要介绍本文就略过了，功能极其强大，包括但不限于：批量重命名神器、快速查看文件内容、集成Everything极速搜索、内置 FTP / FTPS 功能访问云盘、与超算进行交互访问，文件传输、配合插件和代码快速查看nc，tif格式元数据等内容，后续会陆续分享一些个人好评功能，软件的高级功能需要一些上手成本，但强烈推荐使用，刚接触这款软件的建议关键词搜索“total commander”+“清单控沙牛”看这个博主的教程，非常适合入门

---
## 先决条件
这个系列所有推文都会在硬盘根目录下新建一个一级目录："D:\ResearchTools"的文件夹，作为统一管理入口

在该推文中，建议新建
* d:\ResearchTools\Icons\ 作为新建按钮的logo文件夹
* d:\ResearchTools\Tab\ 作为保存面板布局的文件夹

## 保存tab 布局
Tab指的是tc中，下图红框内的各个面板
![PixPin_2026-11-19_17-44-49.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-11-19_17-44-49.png)

打开项目文件夹的tab
如下所示，左面板是一个存放稿件的 manuscript 文件夹面板，右面板是一个存放这个项目figure的文件夹面板

一个面板允许打开多个tab

以下图为例我们右键点击tab，命名为:"Fire risk.tab",保存到："D:\ResearchTools\Tab\Fire risk.tab文件夹”则把当前各个面板的布局保留下来了
![AdobeExpressPhotos_14cbddc64a1b45239265994b152ffd50_CopyEdited.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/AdobeExpressPhotos_14cbddc64a1b45239265994b152ffd50_CopyEdited.png)

## 新建button bar
在下图空白处右键点击后，选择 change，再点击 add
![PixPin_2026-11-19_17-55-55.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-11-19_17-55-55.png)

则会弹出如下窗口
![AdobeExpressPhotos_df8b13ea997944c8af973730469ac144_CopyEdited.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/AdobeExpressPhotos_df8b13ea997944c8af973730469ac144_CopyEdited.png)

填以下内容
- Command： OPENTABS
- Parameters：对应 .tab 文件的完整路径
- Start path：留空
- Icon file：自选一个图标，一般是ico格式。如果自己没有准备好ico文件，可以先输入C:\Windows\System32\shell32.dll，从系统自带的icon选择
- Tooltip：写布局名称

**按**：注意这里的Icon file，可以自定义选择，我截屏中，“1”，“2”，“3”这些icon图标，是我直接让gpt生成png格式的logo以后，转为ico格式，然后保存到 d:\ResearchTools\Icons\ 文件夹的，选用icon时候，从该文件夹选择即可

## 效果预览
在任意文件夹目录下，点击我之前保存好的 面板布局1 和 面板布局3，所有文件夹会立刻恢复我当初保存这两个面板时候的布局
方便在不同项目之间来回切换，要点一下按钮，整套布局就回来

（录屏未随网页版本发布。）
