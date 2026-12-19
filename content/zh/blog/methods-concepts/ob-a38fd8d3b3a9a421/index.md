{
  "title": "地学方法-在超算上编译和验证 NFDRS4",
  "date": "2026-07-02",
  "draft": false,
  "math": true,
  "obsidian_published": true
}


**场景描述**：记录在linux超算上编译NFDRS4的过程，NFDRS是用于计算燃烧指数（burning index）的一个程序。这个程序提供win平台和linux平台源码，但是在linux平台运行这个程序能够支持大规模计算。注意这篇教程只记录了编译这个软件的过程。

---
## 1. 检查系统环境

编译前可以先查看一下当前超算环境下编译器（compilers；如gcc，g++等），构建工具（build tool；如cmake，make等），版本控制工具（Version Control Tool，如Git等）

**按**：关于超算上的开发工具，一般是如下分类
> Development Tools
> ├── Compilers
> │   ├── GCC
> │   └── Intel
> ├── Build Tools
> │   ├── CMake
> │   ├── Make
> │   └── Ninja
> └── Version Control Tools
>     └── Git

如图，可以看到当前超算默认的开发环境
![PixPin_2026-07-04_15-49-13.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-07-04_15-49-13.png)

### 查看可用环境
一般来说超算的默认环境版本都较低，许多程序对编译环境的版本都有要求，比如githup上NFDRS的源码包指出最低cmake版本是3.1.3
![PixPin_2026-07-04_16-02-58.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-07-04_16-02-58.png)

对于NFDRS，查看一下gcc和cmake的版本即可，使用如下命令查看可用版本
![PixPin_2026-07-04_16-00-27.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-07-04_16-00-27.png)
**按**：图中虽然把cmake放在compilers目录下，但是严格来说cmake不是“编译器”，编译器是负责把源码编译为可执行文件的，cmake更多像是“管理和生成编译流程的工具”，不过很多超算为了在文件管理上的方便，把cmake也放在compillers目录下

### 加载对应模块
注意这里有个坑，在这个案例中，推荐采用低版本的gcc/7.5.0进行后续的编译，如果采用10.2.0，会遇到一个警告，这个警告会影响后续的编译过程
所以最终加载的编译环境是
* gcc/7.5.0
* cmake3/3.24.3

![PixPin_2026-07-04_16-29-21.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-07-04_16-29-21.png)

## 下载NFDRS源码
NFDRS源码链接[firelab/NFDRS4](https://github.com/firelab/NFDRS4)，
创建好目录后，转到目录路径当中，就可以在线下载源码

```
mkdir -p ~/software
cd ~/software
git clone https://github.com/firelab/NFDRS4.git
cd NFDRS4
```

下载完成以后，应该看到如下文件
![PixPin_2026-07-04_16-36-46.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-07-04_16-36-46.png)

## 编译NFDRS
### 编译第三方依赖库
这一步是编译第三方依赖库，分别执行如下命令
```
cd ~/software/NFDRS4/extern/config4cpp
make -j4
```

检查静态库
```
find lib -maxdepth 1 -type f -name "*config4cpp*.a" -ls
```

正常情况下应该看到
```
lib/libconfig4cpp.a
```
![PixPin_2026-07-04_16-42-35.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-07-04_16-42-35.png)
**按**：注意，如果后续更换了gcc的版本（比如这个案例中用的是gcc7.5.0），应该重新编译这个依赖，不能够用gcc版本编译的`config4cpp`与另一个gcc版本构建的NFDRS4随意混用。
重新编译过程如下，编译前记得使用 make clean 命令移除旧依赖
```
cd ~/software/NFDRS4/extern/config4cpp
make clean
make -j4
```

### 配置NFDRS
推荐使用独立构建目录，不要直接在源码根目录中生成CMake缓存：
```
cd ~/software/NFDRS4

cmake -S . -B build \
  -DCMAKE_BUILD_TYPE=Release \
  -DCONFIG4CPP_DIR="$HOME/software/NFDRS4/extern/config4cpp/include" \
  -DCONFIG4CPP_LIB="$HOME/software/NFDRS4/extern/config4cpp/lib/libconfig4cpp.a" \
  -DCMAKE_INSTALL_PREFIX="$HOME/software/NFDRS4-install"
```

各参数含义如下：

|参数|含义|
|---|---|
|`cmake ..`|使用上一级源码目录中的`CMakeLists.txt`|
|`CMAKE_BUILD_TYPE=Release`|编译优化后的正式版本|
|`CONFIG4CPP_DIR`|`config4cpp`头文件目录|
|`CONFIG4CPP_LIB`|`config4cpp`静态库完整路径|
|`CMAKE_INSTALL_PREFIX`|安装到个人目录，避免使用`sudo`|

成功时末尾应出现：
```
-- Configuring done
-- Generating done
-- Build files have been written to: /home/USERNAME/software/NFDRS4/build-gcc75
```

检查CMake识别到的依赖路径：
```
grep -E "CONFIG4CPP_(DIR|LIB)" CMakeCache.txt
```
![PixPin_2026-07-04_16-53-39.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-07-04_16-53-39.png)

### 正式编译
在build目录运行如下命令
`cmake --build . --parallel 4`
编译成功的话，末尾应该包含
```
[100%] Built target FireWxConverter
[100%] Built target NFDRS4_cli
```

![PixPin_2026-07-04_16-57-43.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-07-04_16-57-43.png)

然后安装到个人目录`cmake --install .`,可以看到FireWxConverter
和NFDRS4_cli两个程序
![PixPin_2026-07-04_17-02-13.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-07-04_17-02-13.png)

执行程序会报参数配置缺失，但是也是说明程序是安装成功了的
![PixPin_2026-07-04_17-05-01.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-07-04_17-05-01.png)

NFDRS4 编译后主要产生两个程序：
- `NFDRS4_cli`：读取 FW21 格式气象数据并计算燃料湿度及 NFDRS 指数；
- `FireWxConverter`：将 FW13 气象数据转换成 FW21 格式。

**按**：这里需要特别注意一下，每次运行NFDRS程序的时候，应该是要提前加载一下gcc7.5.0`module load gcc/7.5.0`的
因为之前编译第三方依赖库的时候，依赖的是gcc7.5.0，所以每次运行nfdrs，需要重新加载一下这个gcc7.5.0

以下图片是我新打开一个shell以后，如果不加载gcc7.5.0，会遇到报错，但是如果加载的话，错误就没有了
![PixPin_2026-07-04_17-10-25.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-07-04_17-10-25.png)
