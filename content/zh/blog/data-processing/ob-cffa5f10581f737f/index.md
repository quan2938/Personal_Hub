{
  "title": "数据准备-使用Python Earthaccess包批量下载NASA-Earthdata数据",
  "date": "2025-08-07",
  "draft": false,
  "math": true,
  "obsidian_published": true
}



**场景描述**：主要介绍使用Python Earthaccess包批量下载NASA Earthdata，并在示例中介绍了如何批量下载SMAP 1km尺度的土壤湿度数据和NLDAS Noah Land Surface Model数据

## 1. 创建账户
[NASA Earthdata](https://disc.gsfc.nasa.gov/)网页链接

这里就不过多介绍了，先在这个界面创建一个账户，跟着提示来就行

## 2. 链接GES DISC到个人账户
GES DISC (Goddard Earth Sciences Data and Information Services Center)类似于一个“数据分发中心”

如下图，这个步骤我是跟着这个[Data Access](https://disc.gsfc.nasa.gov/information/documents?title=Data%20Access)的教程来的，跟着来操作就行，

![Clip_2024-10-30_22-29-49.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410302229088.png)

不过我貌似记得，哪怕不设置，这个“NASA GESDISC DATA ARCHIVE”也是默认出现在你的“Approved Applications”界面的？  记不大清了，直接贴一张我设置后的结果，如下：
![Clip_2024-10-30_22-32-44.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410302232891.png)

## 3. 配置Generate Earthdata Prerequisite Files（重要）

这个步骤是使用python访问GES DISC文件的必备先决文件，把这个步骤解决后续基本就很顺利了，这是关于[配置Earthdata先决条件的原教程](https://disc.gsfc.nasa.gov/information/howto?title=How%20to%20Generate%20Earthdata%20Prerequisite%20Files)

总结一下就是，需要在个人pc上提前配置好：
1. `.netrc`文件
2. `.urs_cookies`文件
3. `dodsrc`文件
4. 一个登录令牌文件（可选）

注意在开始以下步骤前，确保python版本在3.10以上，因为后续有个包要求3.10以上版本的python

以下是我的配置过程，建议优先看我的，🤣

### 3.1 手动创建先决文件
**按**：我是把全部教程看完一遍以后才发现后面有个使用python自动创建的方法（我麻了），第一次安装的朋友，建议直接跳到后续的3.2部分开始看，自动安装不成功的话，再来试试手动创建

#### 使用记事本创建.netrc文件
1. 以管理员方式打开记事本，敲入`machine urs.earthdata.nasa.gov login 用户名 password 密码`![](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410302245451.png)
2. 将该文件保存在C盘的用户名下，我的`.netrc.txt`文件保存地址为：`C:\Users\zhangquan\.netrc.txt`
**按**：教程说是要直接保存到C盘根目录下即可，实操发现，`.netrc.txt`文件与后续一个xx文件貌似要在同一个文件夹，我索性保存到个人用户文件夹下了，后续下载数据过程并不会报错，安了~

#### 创建.urs_cookies文件
1. 键盘敲入win + r后，输入cmd，回车
2. 确保命令行界面在C盘个人目录下，并输入`type NUL > .urs_cookies`,这样就会创建一个名为.urs_cookies的空文件，如图![Clip_2024-10-30_22-56-12.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410302256668.png)

#### 创建.dodsrc文件
1. 键盘敲入win + r后，输入cmd，回车
2. 确保命令行界面在C盘个人目录下，并输入`type NUL > .dodsrc`
3. 打开生成的`.dodsrc`文件，如图所示，敲入以下命令后保存：![Clip_2024-10-30_23-02-34.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410302303517.png)

### 3.2 使用python创建先决文件
以下操作过程，均是使用conda新建立一个环境后，在这个新创建的环境中执行的命令

**按**：补充这句是为了说明这个新的环境是没有提前安装任何python 包的，当然其实不创建环境,，去安装也行，不过我习惯了采用不同环境管理包，创建环境步骤不是必须项，我这里也没有介绍

#### 创建.dodsrc和.urs_cookies文件
直接在IDLE中（我用的是VScode），新建一个py文件，输入代码:
``` python
from subprocess import Popen
import platform
import os
import shutil

homeDir = os.path.expanduser("~") + os.sep

# Create .urs_cookies and .dodsrc files
with open(homeDir + '.urs_cookies', 'w') as file:
    file.write('')
    file.close()
with open(homeDir + '.dodsrc', 'w') as file:
    file.write('HTTP.COOKIEJAR={}.urs_cookies\n'.format(homeDir))
    file.write('HTTP.NETRC={}.netrc'.format(homeDir))
    file.close()

print('Saved .urs_cookies and .dodsrc to:', homeDir)

# Copy dodsrc to working directory in Windows
if platform.system() == "Windows":  
    shutil.copy2(homeDir + '.dodsrc', os.getcwd())
    print('Copied .dodsrc to:', os.getcwd())
```

之后在用户文件下会出现如图所示的文件：
![Clip_2024-11-03_19-22-15.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202411031922646.png)

**按**：看来这个创建好的文件果然是会放在**C盘的用户名目录下**，那我前面手动使用记事本创建.netrc文件的保存地址是正确的，nice

#### 创建 `.netrc` 文件
**按**：后续还有个更简单的方法（使用Earthaccess包创建 `.netrc` 文件），可以直接跳过这里，每次我创建完以后就发现一个更简单的方法，淦

代码如下：
``` python
from subprocess import Popen
from getpass import getpass
import platform
import os
import shutil

urs = 'urs.earthdata.nasa.gov'    # Earthdata URL to call for authentication
prompts = ['Enter NASA Earthdata Login Username \n(or create an account at urs.earthdata.nasa.gov): ',
           'Enter NASA Earthdata Login Password: ']

homeDir = os.path.expanduser("~") + os.sep

with open(homeDir + '.netrc', 'w') as file:
    file.write('machine {} login {} password {}'.format(urs, getpass(prompt=prompts[0]), getpass(prompt=prompts[1])))
    file.close()

print('Saved .netrc to:', homeDir)

# Set appropriate permissions for Linux/macOS
if platform.system() != "Windows":
    Popen('chmod og-rw ~/.netrc', shell=True)
```

![Clip_2024-11-03_19-29-33.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202411031929852.png)

#### 使用Earthaccess包创建 `.netrc` 文件
完成这一步的话，需要提前安装一下这个包： `earthaccess`，这个包安装简单
基本上使用命令：`conda install earthaccess`都能安装成功

之后，再敲入代码：
``` python
import earthaccess
auth = earthaccess.login(strategy="interactive", persist=True)
```

根据代码提示，敲入账户密码即可，如下：
![Clip_2024-11-03_19-42-19.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202411031942105.png)

### 3.3可选安装项-配置登录令牌（ Login Token）
没搞明白具体是个咋回事，也没有细看了，可以去看原教程，但是我这里也同时配置了一下，一般情况下不配置也没事

注意令牌的有效期是60天，之后需要重新配置

同样也是新建一个py文件后，敲入代码,然后再终端输入账户密码即可
``` python
import requests
from base64 import b64encode
from getpass import getpass
import os

# Earthdata Login URL for obtaining the token, and creating one if it doesn't exist
url = 'https://urs.earthdata.nasa.gov/api/users/find_or_create_token'

# Earthdata Login credential prompts
prompts = ['Enter NASA Earthdata Login Username \n(or create an account at urs.earthdata.nasa.gov): ',
           'Enter NASA Earthdata Login Password: ']

# Get credentials from user input
username = getpass(prompt=prompts[0])
password = getpass(prompt=prompts[1])

# Encode credentials using Base64
credentials = b64encode(f"{username}:{password}".encode('utf-8')).decode('utf-8')

# Headers with the Basic Authorization
headers = {
    'Authorization': f'Basic {credentials}'
}

# Make the POST request to get the token
response = requests.post(url, headers=headers)

# Check if the request was successful
if response.status_code == 200:
    # Parse the response JSON to get the token
    token_info = response.json()
    token = token_info.get("access_token")
    print("Token retrieved successfully")

    # Define the path for the .edl_token file in the home directory
    token_file_path = os.path.join(os.path.expanduser("~"), ".edl_token")

    # Write the token to the .edl_token file
    with open(token_file_path, 'w') as token_file:
        token_file.write(token)

    print(f"Token saved to {token_file_path}")

else:
    print("Failed to retrieve token:", response.text)
```

**小结**：
经过以上，需要的各类“先决文件”就都已经准备好了

## 4.使用Python访问GES DISC Data
#### 安装必备的python包
安装以下这些包，能够便于后续处理，安装过程也都蛮简单的

1. `conda install requests`
2. `conda install pydap version==3.5` 或`pip install "pydap==3.5"`
	* 这里，官方推荐使用3.5版本，但是注意这个3.5版本是要求3.10以上的python版本的，低于这个版本的python在安装前要升级一下python版本
3. `conda install xarray`
4. `conda install netCDF4=1.6.2`, 如果安装失败，可以先执行添加`conda-forge`仓库的命令后再安装 (其他命令也一样),如下
	* ` conda config --add channels conda-forge` 
5. `conda install earthaccess` 
	* 之前已经安装过了可以略过

经过以上，需要的包就安装好了

## 5. 使用earthaccess包下载数据
重度使用患者强烈建议学习一下这个[earthaccess的指导界面](https://earthaccess.readthedocs.io/en/latest/)

这个指导界面详细介绍了怎么安装包，怎么快速访问数据，甚至在线处理等内容

轻度使用患者看我的就行

在指导界面中，比如这里，就展示了数据是怎么通过代码去查询的
![Clip_2024-12-01_15-28-57.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202412011529974.png)

上图展示的是根据Short_name去检索文件，实际上还选的参数还包括doi，version，keyword等

**按**：但是我发现一般根据Short_name去检索文件成功率比较高一点

### 5.1 下载示例1：下载SMAP 1km尺度的土壤湿度数据
[SMAP 1km分辨率土壤湿度数据原始链接](https://nsidc.org/data/nsidc-0779/versions/1)
``` python
import earthaccess
  
auth = earthaccess.login()
results = earthaccess.search_data(
    short_name="NSIDC-0779",              
    temporal=("2018-08-30", "2018-08-31"),  
    bounding_box=(-125, 24, -70, 50))

print(f"找到 {len(results)} 个数据文件，开始下载...")
download_dir= r"D:\Data\SMAP2"  
download_files = earthaccess.download(
    results,
    local_path=download_dir)

print("Downloaded files:", download_files)
```
**按**：以上代码是可以实现根据时间进行批量下载，但是下载下来的数据，实际上并不能根据代码中指定的区域范围进行下载，后续也没有继续解决这个问题，下载后再去进行二次裁剪的，可能是因为我下载的SMAP 1km原始数据在数据中心就是以全球范围存储的？加之`earthaccess`这个包是不提供数据裁剪功能的，所以下载下来是全球范围

**再按**：GEE上目前好像是没有提供这个SMAP 1km土壤湿度数据产品的（2024年12月15日）


### 5.2 下载示例2：下载NLDAS Noah Land Surface Model数据
**按**：这个数据([NLDAS_NOAH0125_H](https://disc.gsfc.nasa.gov/datasets/NLDAS_NOAH0125_H_002/summary?keywords=NLDAS_NOAH0125_H_002))是一个土地表面模型的输出数据，当时帮朋友下载的，最终其实是采用一个笨一点的方法下载的。由于这种模式数据输出变量特别多，在很多场景下我们可能只需要下载这个数据集中的某些变量，但是这个earthaccess包是不能做到筛选这个数据集中的某些变量进行下载的

所以导致的一个结果是，下载下来的数据中会包含很多我们不需要的变量，导致数据量庞大，当时我也没找到一个比较好的解决方案，笨一点的方法就是把数据集全部下载到本地，然后本地处理，把需要的变量再导出来

有两个解决思路是：
1. 搭配earthaccess包和xarray包，由于earthaccess包提供了在线访问与处理功能，可以搭配xarray在线处理，筛选好需要的变量后再统一下载，当时捣腾了一会也没整明白，期待高手
2. 对于这个数据，wget应该可以提供更多灵活的下载方式，我猜可以，但我也没弄，期待高手again

以下是earthaccess包的下载代码
``` python
import earthaccess

auth = earthaccess.login()

results = earthaccess.search_data(
    doi="10.5067/47Z13FNQODKV",
    short_name="NLDAS_NOAH0125_H",
    temporal=('2022-01-01', '2022-01-02'),
    bounding_box=(-97.189, 36.06, -97.185, 36.07))

print(f"找到 {len(results)} 个数据文件，开始下载...")


download_dir = r"D:\Data\NLDAS_NOAH0125_H"  
download_files = earthaccess.download(
    results,
    local_path=download_dir)
    
print("Downloaded files:", download_files)
```

