{
  "title": "Geo Methods-Calculating the Fire Weather Index (FWI)",
  "date": "2025-08-07",
  "draft": false,
  "math": true,
  "translationKey": "fwi-calculation"
}

**Context:** An index that might be used during experiments. There is an open-source code package on GitHub. I spent two days looking into it—it's actually quite simple and worth learning, as it gives us a few more angles to analyze problems.

---
## Introduction to the FWI Index
FWI stands for Fire Weather Index. For the specific meaning of the index, you can directly search keywords on CNKI or Google Scholar to find relevant literature for details. It can simply be understood as **a widely used index to represent fire risk**, so I won't go into detail here.

GitHub repository for calculating FWI: [https://github.com/buckinha/pyfwi](https://github.com/buckinha/pyfwi)

**Marginalia: **It is recommended to read the readme file before installation; it explains in detail how to use it.

According to the GitHub project description, in short, you only need temperature, relative humidity, precipitation, and wind speed to calculate FWI and its 5 related sub-indices. It's pretty straightforward.

## Installing the pyFWI Package
### Modify FWIUnitTest.py Before Installation
As shown in the figure below:
![PixPin_2026-12-25_00-40-53.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-12-25_00-40-53.png)

### Installation Process
I won't go into details here. Note that I installed it in a specific conda environment. This step is optional, but it is generally recommended to use separate environments to manage Python packages for different projects.

See the figure for details:
![Clip_2024-10-02_14-28-39.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410021428490.png)

## Testing Whether the Installation Succeeded
### Method 1
![Clip_2024-10-02_14-33-41.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410021433717.png)

### Method 2
![Clip_2024-10-02_14-36-07.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410021436312.png)

## Calculating the FWI Index
Using the test data as an example, here is how to use this package:
### Running via Command Line
Here I ran it in the Anaconda Powershell Prompt command-line interface:

![Clip_2024-10-06_16-18-15.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410061618342.png)

### Running in an IDE
Ever since I started using Python, I've always used Spyder, so I also tested running the code through Spyder.

In the call at the bottom of the `FWI.py` program, just specify the path to the CSV file directly, as shown below:
![Clip_2024-10-06_16-52-10.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410061652668.png)

## Comparing Calculation Results
I compared the results with the online calculation on the MesoWest Alaska Fire & Fuels website (https://akff.mesowest.org/tools/fwi/).

The results calculated by the code match the webpage results:
![Clip_2024-10-06_15-56-08.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410061556361.png)
## Caveats
### Regarding Input Units
As shown below, the code clearly specifies the input data units and data timing—generally requiring data taken at 12:00 PM on that day:
![Clip_2024-10-06_17-01-17.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410061701206.png)

However, in practice, considering data availability, quite a few papers actually use daily means/extremes, etc.
For example: in the paper *Global wildland fire season severity in the 21st century*, P56 paragraph 2 mentions using daily mean data from NCEP reanalysis.

For example: in the paper *Climate change is increasing the likelihood of extreme autumn wildfire conditions across California*, paragraph 2 of the Data and Methods section mentions: "using maximum temperature, minimum relative humidity, wind speed, and precipitation), irrespective of fuel type and abundance"

Marginalia: I'll also paste the papers here so it's easy to find evidence (citations) later lol.

### Regarding Some Initial Values
The setup method is as follows—just modify the CSV document directly:
![Clip_2024-10-06_17-21-48.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/0101-image/202410061722646.png)

**Postscript: **
1. There is actually quite a lot of research you can do with FWI. For the two papers mentioned above, some of their analytical angles are worth learning from.
2. As far as I know, the FWI calculation process does not take into account fuel, soil moisture, or other similar information, which makes it quite different from the calculation of BI (Burning Index).
