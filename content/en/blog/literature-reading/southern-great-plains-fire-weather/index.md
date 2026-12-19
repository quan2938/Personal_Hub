---
title: "Deep Read-What Drives Future Extreme Fire Weather vs Burn Probability in the Southern Great Plains"
date: 2026-09-07
draft: false
math: true
translationKey: southern-great-plains-fire-weather
---

**Context**: Sharing a paper I recently published, with part of the processing code publicly released. Rather than following the manuscript's exact structure, this post pairs each method directly with its results, followed by a brief summary and discussion at the end.

---
## Key Takeaways
1. Rising temperatures and falling humidity are the primary drivers behind the increasing frequency of future extreme fire weather.
2. Wind speed is the most important meteorological factor governing changes in burn probability.
3. Extreme fire weather frequency and burn probability are jointly regulated by distinct meteorological mechanisms.

Citation: Zhang, Q., Yang, J., Fang, S., Desjardins, A., Yang, H., Jiao, X., Zou, C., 2026. Different meteorological drivers govern future extreme fire weather frequency and burn probability in the Southern Great Plains. Agricultural and Forest Meteorology 390, 111458. https://doi.org/10.1016/j.agrformet.2026.111458

## Study Area
![Figure 1 - Study area distribution](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260907164807389.png)
The study areas sit in the U.S. Southern Great Plains, near Amarillo (a), Oklahoma City (b), San Antonio (c), and Dallas (d). Each site consists of 2–3 Hydrologic Unit Code 10 watersheds, covering roughly 37,000 ha.
**Marginalia**: Fire-behavior models like this are built for landscape-scale simulations and aren't well suited for large-scale runs.

## Data and Methods
### FARSITE Model
FARSITE is a fire-behavior model whose core inputs include static fuel data, topography, dynamic weather, and ignition points.
It comes in both a desktop version and a [command-line version](https://www.alturassolutions.com/FB/FB_API.htm). For research papers, the command-line version is generally the way to go.

### Landscape and Fuel Data
Drawn from the LANDFIRE 2022 dataset—publicly available and straightforward to download, so I won't belabor the details.

One caveat worth noting: FARSITE has weak spotting capabilities. In LANDFIRE 2022, many narrow roads get classified as non-burnable, slicing up the resulting burn maps as shown below:
![PixPin_2026-09-07_17-02-22.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-09-07_17-02-22.png)
In real wildfires, embers routinely jump across roads like these.

A common workaround is to reclassify narrower roads to match surrounding fuel types while keeping wider highways intact. In the paper, I handled this with the Nibble tool in ArcGIS Pro (details below):
![PixPin_2026-09-07_17-06-08.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-09-07_17-06-08.png)

### Weather Data and Temporal Downscaling
FARSITE requires hourly weather inputs, whereas most future climate projections are daily. To bridge that gap, we used historical NLDAS-2 data to statistically downscale NEX-GDDP-CMIP6 projections from six ESMs (CESM2, EC-Earth3, GFDL-ESM4, IPSL-CM6A-LR, MIROC6, and MPI-ESM1-2-HR) under SSP2-4.5 and SSP5-8.5.

Put simply, this downscaling transfers the diurnal cycle of historical weather variables onto future daily projections.

**It preserves the daily mean meteorological variables and daily precipitation totals from NEX-GDDP-CMIP6—retaining the climate models' projected daily change signals—while assuming that sub-daily (e.g., hourly) variation patterns from historical NLDAS-2 still hold under future climates.**

We processed four study sites in the paper, though the workflow scales easily to more variables and larger regions. Keep in mind this is strictly a statistical temporal downscaling.

The processing code is publicly available here: [https://github.com/quan2938/CMIP6-NLDAS-weather-processing](https://github.com/quan2938/CMIP6-NLDAS-weather-processing)

**Marginalia**: This approach carries an inherent limitation: it assumes hourly fluctuation patterns in historical NLDAS-2 won't shift in the future. During peer review, reviewers flagged this concern—yet one also noted, *"This is a practical solution."* Because our downstream fire-danger analysis doesn't hinge primarily on hourly fluctuation dynamics (nor is it a study of future sub-daily meteorology), this was judged an acceptable caveat.
If you're thinking of adopting this workflow for future data, be sure to include a clear note on how to interpret the results at the end of your paper.

### Calculating the Burning Index and Identifying Extreme Fire Weather (Plus Validation)
We computed daily Burning Index (BI) using NFDRS v4 and defined the 95th percentile of historical BI as the threshold for extreme fire weather—anything above it counts as an extreme fire weather day.

A key piece of this section is validating both BI and the extreme fire weather definition.

Using the Program Analysis Fire-Occurrence Database, we tested how well BI and extreme fire weather actually capture real wildfire events:

**Testing BI's ability to capture fires:** Compare BI on actual fire days against BI on randomly sampled "normal" days. If BI genuinely reflects fire danger, fire-day values should run systematically higher—measured via ROC/AUC, where 1.0 = perfect separation and 0.5 = pure chance.

**Testing extreme fire weather's ability to capture fires:** By definition, random chance puts only 5% of days above the 95th percentile. In real wildfires, the share falling above that line should be far higher—that ratio is Lift. The higher the Lift, the more trustworthy the "extreme weather" cutoff.

These two checks build on each other: first prove BI works, then prove that the BI-based extreme weather threshold captures real fires. Only once both hold up do the future frequency trends and the random sampling from the extreme-weather pool for fire-risk modeling carry real weight.

**Marginalia**: For validating fire danger indices, this paper is also a solid reference: [Performance of Fire Danger Indices and Their Utility in Predicting Future Wildfire Danger Over the Conterminous United States](https://agupubs.onlinelibrary.wiley.com/doi/full/10.1029/2023EF003823)
#### Validation Results
As shown below, both BI and extreme fire weather perform fairly well. Panel (a) filters for fires larger than 1,000 acres, yielding an AUC of 0.705:
![Figure 2 - Validation of BI and extreme fire weather](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260908145714293.png)

The supplementary material breaks this down by fire size: as fire size shrinks, AUC drops—consistent with the validation paper cited above.
![Figure S2 - AUC values across different fire sizes](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/FigureS2.png)
That suggests BI is particularly strong at capturing extreme wildfires.

### Simulation Strategy
In short, for each study period, we randomly drew a 24-hour weather sequence from the corresponding extreme fire weather pool as input for FARSITE.

Ignition points were distributed uniformly at random across each study area. Burn probability was calculated as: *(number of times a pixel burned) / (total number of ignition points in the study area)*.

In total, we ran 144 simulation combinations encompassing 820,800 independent simulations:
![PixPin_2026-09-07_18-18-20.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-09-07_18-18-20.png)
**Marginalia**: These runs were executed via massive parallel computing on a workstation—both the data volume and computational load were substantial.

#### Simulation Results
FARSITE outputs multiple file types, mostly GeoTIFFs representing fireline intensity, arrival time, flame length, and more.

The maps below show burn probability rising steadily over time, especially under SSP5-8.5—though accompanied by fairly wide confidence intervals:
![Figure 5 - Burn probability maps across periods and scenarios](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/Figure5.png)

![Figure 4 - Mean burn probability changes across the four study areas](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/Figure4.png)

### Statistical Analysis
This covers two sections of the manuscript:
2.7. Quantifying the meteorological drivers of changes in extreme fire weather
2.8. Assessing the effect of meteorological variables on the changes in burn probability

In 2.7, put simply: fit a binomial logistic regression linking the binary outcome ("extreme fire weather day or not") to five standardized meteorological variables (temperature, humidity, wind speed, solar radiation, precipitation) plus city/model/scenario covariates. Then multiply each coefficient by its standardized future-minus-baseline mean change to decompose the projected probability shift across individual drivers, and finish with a multi-model ensemble mean.

In 2.8, put simply: run a partial correlation analysis (controlling for the other meteorological variables to isolate each factor's "net" association with burn probability changes), and use partial $R^2$ to quantify how much variance each variable independently explains.

**Marginalia**: See the paper for full details. Honestly, there's more methodological flexibility in this part—you don't necessarily have to lock into one specific statistical test.

#### Results for 2.7 — Contributions of Meteorological Factors to Extreme Fire Weather
Take a look at the two figures below:
![Figure 3 - Temporal trends in extreme fire weather frequency and driver contributions](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-09-08_15-10-04.png)

![Figure S3 - Changes in each meteorological factor relative to the historical period](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/FigureS3.png)

Extreme fire weather frequency keeps climbing, <u>driven primarily by rising temperatures and falling relative humidity</u>.

This aligns closely with a *Nature Climate Change* study: [Observed increases in extreme fire weather driven by atmospheric humidity and temperature](https://www.nature.com/articles/s41558-021-01224-1#auth-Piyush-Jain-Aff1), which found that declining relative humidity and rising temperatures are the main culprits behind global increases in extreme fire weather.

The difference is that the *NCC* paper used FWI as its proxy for extreme fire weather, whereas we used BI. FWI was designed mainly for forested landscapes, while BI spans multiple fuel types including forests, grasslands, and shrublands.

**Marginalia**: The *NCC* paper's statistical toolkit isn't overly complex either—mostly standard MK and pMK trend tests.

#### Results for 2.8 — Contributions of Meteorological Factors to Burn Probability
Running a partial correlation between changes in each meteorological variable and changes in burn probability reveals that <u>wind speed changes are the primary driver of burn probability changes</u>:
![Figure 6 - Partial correlation coefficients of meteorological variables with burn probability](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/figure6.png)

## Discussion
For the detailed results, see the paper. Here I'll pull together a few broader thoughts from doing this project:

1. Neither extreme fire weather nor burn probability rising in the future is a surprise—but the trend comes with substantial uncertainty, stemming largely from spread across the ESMs. Models broadly agree that temperatures will keep climbing, whereas relative humidity and especially wind speed diverge noticeably across ESMs. If you're aiming for high-impact work using future climate projections, it pays to include a larger ensemble of ESMs and report confidence intervals clearly.

2. Wind speed is the top driver of burn probability—*conditional on already being in extreme fire weather*, because strong winds dramatically accelerate fire spread. Warming and drying generate more and more extreme fire weather days, while wind speed governs burn probability once those conditions arrive. That framing is one of the fresher narrative angles in this manuscript.

3. Studying burn probability goes a step deeper than purely weather-defined "fire danger." Even though absolute burn probability depends heavily on input accuracy (weather, topography, fuel) and won't always map one-to-one to real-world ignition odds, its *relative* spatial signal still matters a great deal for ranking risk across landscapes (e.g., Area A burns more readily than Area B). Operationally, that's much more actionable for things like home wildfire insurance pricing.

## Postscript
A few lessons learned along the way:

1. Even for a small-scale study, the pipeline adds up fast—weather processing, BI calculation, massive FARSITE simulations and post-processing, and statistical analysis. Clean up as you go, stay organized, archive everything once done, and share your outputs to keep the conversation moving with peers.

2. Avoid overstating your findings, and don't dodge known limitations. Be disciplined with academic phrasing, don't read or cite prior work sloppily, and never inflate your own contribution by selectively overlooking existing studies. An earlier draft of this paper had a very different framing that leaned too hard on wind speed driving future fire danger—a claim that understandably raised eyebrows among domain reviewers. Seeing one reviewer shift from *"For all of these reasons, I am currently not convinced regarding the main conclusion of the paper."* to *"The authors have done incredible work for a revision. All my comments have been well addressed"* honestly felt pretty emotional.

3. Don't hide limitations. For modeling and projection work, caveats are unavoidable—frame them constructively as "considerations for interpreting the results." Most papers won't single-handedly solve a grand challenge; breakthroughs take timing, patience, and steady accumulation. Being *"a meaningful contribution to the literature"* is already a solid outcome.

4. If this post or the paper helps your work, I'd really appreciate a citation! For anything related to FARSITE, BI calculation/validation, or wildfire science in general, feel free to reach out and chat. 😀
