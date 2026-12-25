{
  "title": "MetaSkill-Total Commander Research Workflow(part 1)- One-Click Switch Between Project Folders via Tab Layouts",
  "date": "2026-11-19",
  "draft": false,
  "math": true,
  "translationKey": "total-commander-tab-layout"
}

**Context**: Total Commander (TC) is an extremely powerful file manager designed primarily to replace Windows' built-in "File Explorer." In our daily file management, we often need to switch back and forth between several projects: opening manuscript and figure folders when writing a paper, or opening data and output folders when running analyses. Clicking through layers and layers of folders every time you switch is not only time-consuming but also easily breaks your train of thought. This post introduces how to save the folder combinations needed for each project as a tab layout, allowing you to switch quickly with just a single button click.

**Marginalia**: I will skip the main introduction to TC in this post. Its features are extremely powerful, including but not limited to: an awesome batch rename tool, quick file content viewing, blazing-fast search with Everything integration, built-in FTP/FTPS to access cloud drives, interacting with and transferring files to/from HPC clusters, and quickly viewing metadata for `.nc` and `.tif` formats using plugins and scripts. I will gradually share some of my personal favorite features in future posts. The advanced features do have a bit of a learning curve, but I highly recommend using it. 

---
## Prerequisites
For all posts in this series, we will create a new top-level directory in the root of the drive: `D:\ResearchTools` as our unified management entry point.

For this specific post, it is recommended to create:
* `d:\ResearchTools\Icons\` as the folder for the logos of your new buttons
* `d:\ResearchTools\Tab\` as the folder to save your tab layouts

## Save Tab Layout
"Tabs" refer to the individual panels inside the red box shown in the TC screenshot below.
![PixPin_2026-11-19_17-44-49.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-11-19_17-44-49.png)

Open the tabs for your project folders.
As shown below, the left panel holds the `manuscript` folder, and the right panel holds the `figure` folder for this project.

A single panel allows you to open multiple tabs.

Taking the image below as an example: right-click on a tab, name it `"Fire risk.tab"`, and save it to `"D:\ResearchTools\Tab\Fire risk.tab"`. This saves the current layout of all panels.
![AdobeExpressPhotos_14cbddc64a1b45239265994b152ffd50_CopyEdited.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/AdobeExpressPhotos_14cbddc64a1b45239265994b152ffd50_CopyEdited.png)

## Create a New Button Bar
Right-click on the blank area shown below, select `Change`, and then click `Add`.
![PixPin_2026-11-19_17-55-55.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-11-19_17-55-55.png)

The following window will pop up:
![AdobeExpressPhotos_df8b13ea997944c8af973730469ac144_CopyEdited.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/AdobeExpressPhotos_df8b13ea997944c8af973730469ac144_CopyEdited.png)

Fill in the following fields:
- Command: `OPENTABS`
- Parameters: The full path to the corresponding `.tab` file
- Start path: Leave blank
- Icon file: Choose an icon of your choice, usually in `.ico` format. If you don't have an `.ico` file ready, you can first enter `C:\Windows\System32\shell32.dll` to select from Windows' built-in icons.
- Tooltip: Write the name of the layout

**Marginalia**: Pay attention to the `Icon file` here—you can customize it however you like. In my screenshot, the "1", "2", and "3" icons were actually generated as PNG logos by ChatGPT, converted to `.ico` format, and then saved in the `d:\ResearchTools\Icons\` folder. When choosing an icon, just pick it from that folder.

## Result Preview
From any directory, when I click the pre-saved **Tab Layout 1** and **Tab Layout 3**, all folders immediately restore to the exact panel layout I saved earlier.
It's super convenient for switching back and forth between different projects—just click one button, and the entire layout is right back!

(Screen recording not included in the web version.)
