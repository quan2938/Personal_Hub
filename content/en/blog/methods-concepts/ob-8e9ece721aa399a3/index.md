{
  "title": "Geo Concepts-Introduction to and Calculation of the Fire Weather Index (FWI)",
  "date": "2026-01-05",
  "draft": false,
  "math": true,
  "translationKey": "fwi-introduction"
}

**Context**: This post mainly introduces the structure of the Fire Weather Index (FWI) subsystem within the Canadian Forest Fire Danger Rating System (CFFDRS), the meaning of each component, and its calculation process.

---
## Fire Danger Rating Systems vs. Fire Danger Indices

Fire danger rating systems and fire danger indices are two different concepts.

**Mainstream Fire Danger Rating Systems**
1. Canadian Forest Fire Danger Rating System (CFFDRS)
2. National Fire Danger Rating System (NFDRS, USA)
3. Australian Fire Danger Rating System (AFDRS)

**Mainstream Fire Danger Indices**
1. Fire Weather Index system: One of the key components of CFFDRS. The outputs of the FWI system include: FFMC, DMC, DC, ISI, BUI, FWI.
2. Burning Index: One of the key outputs of the US National Fire Danger Rating System. Other outputs include: ERC, SC, etc.
3. Fire Behaviour Index (FBI): One of the key outputs of the Australian Fire Danger Rating System.

**Summary**
1. These mainstream fire danger indices are generally the key outputs of their respective rating systems. Within these mainstream systems, other indices—such as ISI and BUI in CFFDRS, or ERC in NFDRS—are also widely used to assess wildfire risk.
2. There are also other fire danger indices, such as KBDI (Keetch-Byram Drought Index), which are not outputs of these mainstream fire danger rating systems, yet many studies still apply them to assess wildfire risk.
3. Among these indices, the calculations of BI and FBI require fuel layer inputs, whereas FWI and KBDI only require meteorological inputs.
4. From its name alone, you can tell that the FWI index is generally tailored for forested areas, since the system was originally designed for Canadian forest fire prevention. In contrast, BI and FBI are applicable to a variety of fuel types.

**Marginalia**: No wonder FWI is the most widely used—it is relatively the simplest to calculate, requiring only meteorological data. In addition, the calculations behind these indices are still quite complex. Coming from a remote sensing background, I used to instinctively assume these indices were just simple arithmetic operations between variables or bands. In reality, these fire danger systems are fairly intricate.

## Structure of the FWI System
The required meteorological data inputs are: temperature, relative humidity, wind speed, and precipitation.

In principle, these meteorological inputs should be observations taken at 12:00 local standard time. Regarding the calculation of the FWI system, I previously put together a document: [Geo Methods-Calculating the Fire Weather Index (FWI)](../ob-c20b372dd85e23d8/)

The diagram below introduces the structure of the FWI system, including meteorological inputs, fuel moisture codes, and fire behavior indices:
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260105171537793.png)
[FWI System Structure Diagram Link](https://www.nwcg.gov/publications/pms437/cffdrs/fire-weather-index-fwi-system)
[NWCG Introduction to the FWI System](https://www.nwcg.gov/publications/pms437/cffdrs/fire-weather-index-fwi-system)

**Marginalia**: In official terminology, the full name is the FWI system, while FWI is one specific output within this system.

### Fuel Moisture Codes in the FWI System
Translating "fuel moisture codes" into Chinese actually sounds a bit awkward, though the original English term really is phrased as: "fuel moisture codes."

**Marginalia**: My understanding is that you can simply treat FFMC, DMC, and DC in the FWI system as three different fuel types.
#### FFMC (Fine Fuel Moisture Code)
Represents the moisture content of fine surface fuels (dead leaves, needles) on the forest floor, mainly in shaded areas under the canopy, corresponding to a 16h time-lag fuel. The range is 0–101; the higher the FFMC value, the drier the fuel.

Rule-of-thumb conversion: 100 - FFMC ≈ 10-hour fuel moisture (%)

#### DMC (Duff Moisture Code)
Represents the moisture content of decomposing organic matter (twigs, litter layer), corresponding to an approximately 15-day (360h) time-lag fuel. This value is dimensionless with no upper limit, reflecting the dryness of mid-layer fuels.

#### DC (Drought Code)
Represents the dryness of deep soil and coarse fuels—somewhat similar to the KBDI index—corresponding to an approximately 53-day (1272h) time-lag fuel. The maximum value is 1000, generally reaching around 800 under extreme drought conditions.

**Summary:** FFMC is sensitive to short-term weather changes, whereas DMC and DC are sensitive to long-term drying trends. These two values change slowly, but affect deep-layer fuels. These three codes actually refer to three fuel types.

<u>The "corresponding to xxx time-lag fuel" mentioned above refers to the response time of these three fuels (fine fuels, twigs/litter, deep soil/coarse fuels) to changes in ambient humidity, used to describe the time it takes for the fuel to dry out or absorb moisture.</u>

For example: for FFMC fuels, if there is a pile of dead leaves here, after precipitation occurs, it takes roughly 16h to dry out. For DC fuels, such as large tree roots or deep soil, after precipitation occurs, it takes roughly 53 days to dry.

Reflected in FWI calculations, this represents the "drying/wetting rate"—they change according to different response speeds (timelag). For example, if today's precipitation reaches 10mm, FFMC might drop from 90 to 40, while DMC only drops from 60 to 55, and DC barely changes, dropping only from 400 to 395.

The figure below gives more explanation of how these three fuel codes respond to precipitation. Note that 0.94'', 0.81'', and 7.9'' in the figure represent the precipitation (in inches) during those periods:
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260105182037023.png)
We can observe that:
1. FFMC responds rapidly to precipitation and recovers relatively rapidly.
2. DMC responds moderately to precipitation and recovers moderately.
3. DC changes are the most stable; short-term precipitation has little impact on it. As temperatures rise, DC basically increases steadily until substantial precipitation is encountered.
4. Before June, wildfires are basically FFMC-dominated; from mid-June to early July, they are mainly DMC-dominated; from mid-to-late July to early August, they are mainly DMC-dominated.

> [!NOTE] About Fuel "Response Time"
> In the 40 Scott and Burgan Fire Behavior Fuel Model (FBFM40) fuel classification, a fuel classification regarding fuel "response time" is also involved:
> ![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260108135527432.png)
> Here it is directly represented using 1hr, 10hr, and 100hr. The "response time" of fuels actually corresponds to a "time-lag" concept in fire behavior modeling.
> 
> I previously always understood 1hr, 10hr, and 100hr as the time it takes to burn through that type of fuel. However, combining this with the definitions of FFMC, DMC, and DC in the FWI system:
> 
> 1hr, 10hr, and 100hr actually represent the response time of <u>dead fuels</u> to the environment. Taking the GR3 fuel type as an example, 0.1t of fuel takes 1hr to reach equilibrium with the environment, and 0.4t of fuel takes 10hr to reach equilibrium with the environment.

**Marginalia**: I'll just learn this much for now. Actually, there is quite a lot involved regarding this "response time." In FBFM40, 1hr only refers to the time it takes for the fuel's change amplitude to reach 63.2%, and 63.2% is calculated based on an exponential decay formula of fuel moisture change. The deeper I dig, the finer it gets—I'll look at it again when I actually use it later.
**Further Marginalia**: To clarify a concept: in terminology related to fuel models, so-called "time-lag fuel," "response time," and "fuel moisture time-lag" all refer to the time it takes for this fuel's moisture to reach equilibrium with its surrounding environment after a change occurs.

### Fire Behavior Indices in the FWI System
#### ISI (The Initial Spread Index)
Represents the initial spread potential of a fire, similar to the SC (Spread Component) index in NFDRS. Its calculation inputs are FFMC and wind speed.

#### BUI (The Buildup Index)
Represents the degree of accumulated fuel dryness, similar to the ERC (Energy Release Component) in NFDRS. Its calculation inputs are DMC and DC.

#### FWI (The Fire Weather Index)
Combines ISI and BUI to represent overall potential fire intensity, similar to the BI (Burning Index) in NFDRS. Its calculation inputs are ISI and BUI.

The figure below shows the changing trends of the three fire behavior indices during the fire season. We can observe that FWI generally only reaches a high value when both ISI and BUI reach a high value.
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260108143456326.png)

## Calculation of FWI
This document introduces the calculation of FWI: [Geo Methods-Calculating the Fire Weather Index (FWI)](../ob-c20b372dd85e23d8/)

Focus on the `FWIFunctions.py` script, which introduces the calculation processes of the three fuel moisture codes (FFMC, DMC, DC) and the three fire behavior indices (ISI, BUI, FWI).
### Calculating FFMC
For the calculation of FFMC, please refer specifically to the function script. I added some comments with AI assistance.
The required inputs for this FFMC calculation process are: temperature, relative humidity, wind speed, precipitation, and the previous day's FFMC.

You can understand the role each variable plays by looking at this code.

We can observe that the calculation process of FFMC involves:
1. Adjustment for precipitation (considering the wetting process from rainfall)
2. Adjustment for ambient humidity (drying/wetting process based on the surrounding environment)
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260108154746099.png)

### Calculating DMC
The required inputs for DMC calculation are temperature, relative humidity, precipitation, the previous day's DMC, latitude, and month.

This DMC calculation process is actually also divided into:
1. Wetting process based on precipitation
2. Drying process, which involves latitude and day length

![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260108160826647.png)
**Marginalia**: Wind speed does not play a role in the DMC calculation process; LAT and MONTH are factored into the DMC calculation.

### Calculating DC
The calculation of DC is also very similar to DMC, likewise including a precipitation process and a wetting/drying process.

However, note that the calculation of DC only requires the two meteorological variables TEMP and RAIN, as well as the previous day's DC, LAT, and MONTH.
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260108161540900.png)

> [!NOTE] DC and KBDI
> In the introduction to DC, it was mentioned that this index is somewhat similar to the KBDI index. After looking it up later, they are basically similar as well: the main inputs for KBDI calculation are also daily maximum temperature, precipitation, annual precipitation, and the previous day's KBDI.

**Marginalia**: I feel this code used to calculate FWI is quite useful—it computes both DC (used to represent drought severity) and many other wildfire behavior indices all at once.

### Calculating ISI
The calculation process is as follows, calculated from WIND and FFMC:
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260108162312973.png)
 
### Calculating BUI
The calculation process is as follows, calculated from DMC and DC:
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260108162617644.png)

### Calculating FWI
The calculation process is as follows, calculated from ISI and BUI:
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260108162941242.png)

### Back-Calculating Actual Moisture from DMC
The `FWIFunctions.py` script also provides five equations for back-calculating actual moisture content from DMC. However, note that these five equations are generally tailored to the humus layer (2.5–4 cm depth) of different forest types; the script does not actually use these formulas, but if you want to back-calculate, these formulas can provide a reference.
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260108164313342.png)

**Summary:** Reading through the calculation code for each FWI index gives you a relatively good understanding of the role each meteorological variable plays in it.

## Caveats During FWI Calculation
### Hourly Version of FWI Calculation
There is an hourly version of the FFMC calculation. If meteorological data at an hourly resolution is used simultaneously, hourly FWI can be generated accordingly.

**Marginalia**: I'm not completely sure whether the hourly version simply requires using hourly inputs for the meteorological data, but note that FWI calculations do allow for hourly outputs.

### Restarting After Calculation Interruptions
This generally refers to the "overwintering" issue, because in areas with continuous snow cover in winter, the FWI calculation needs to be restarted (you can no longer use the previous year's values as the input for the new calculation).

This seasonal startup is generally defined as: the third day after snow leaves the area, with default starting values of FFMC=85, DMC=6, and DC=15.

If daily observations are interrupted mid-season and missing values cannot be estimated (that is, interrupted outside of winter):
- You must estimate the fuel moisture codes for the last day of the missing observations.
- And on the first day observations resume, use these estimated values as "yesterday's" fuel moisture codes (because these indices are recursively calculated daily and require the previous day's state as a starting point).

**Marginalia**: I won't extend further on this "overwintering" issue for now; the `FWIFunctions.py` script probably doesn't involve how to handle overwintering. I'll continue writing about it next time—it feels quite important.
