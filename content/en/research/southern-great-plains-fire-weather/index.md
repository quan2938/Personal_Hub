---
title: Different meteorological drivers govern future extreme fire weather frequency and burn probability in the Southern Great Plains
layout: study
authors: [Q. Zhang, J. Yang, S. Fang, A. Desjardins, H. Yang, X. Jiao, C. Zou]
highlight_author: Q. Zhang
summary: Warming and drying primarily explained the projected rise in extreme fire weather days. Under extreme conditions, wind speed had the strongest association with changes in simulated burn probability.
date: 2026-11-15
draft: false
journal: Agricultural and Forest Meteorology
doi: https://doi.org/10.1016/j.agrformet.2026.111458
code_url: https://github.com/quan2938/CMIP6-NLDAS-weather-processing
note_page: /blog/literature-reading/southern-great-plains-fire-weather
collaboration: >
  If you're interested in wildfire behavior modeling, wildfire risk modeling, or BI calculations using NFDRS V4,
  feel free to contact me at [quan.zhang11@okstate.edu](mailto:quan.zhang11@okstate.edu).
  I'd be happy to exchange ideas and explore potential collaborations.
findings_image: afm.png
abstract: >
  Meteorological variables may influence the development of extreme fire weather and subsequent fire spread through different mechanisms. In this study, we assessed future climate-driven wildfire hazard in four areas near Amarillo, Oklahoma City, Dallas, and San Antonio in the Southern Great Plains (SGP). The Burning Index (BI) was used to identify extreme fire weather conditions. Meteorological projections from six Earth System Models (ESMs) under SSP2–4.5 and SSP5–8.5 were combined with FARSITE simulations to evaluate changes in the frequency of extreme fire weather and burn probability, as well as their respective meteorological drivers, during the historical (2000–2019), mid-century (2040–2059), and late-century (2080–2099) periods. The multimodel projections showed increases in extreme fire weather days across all study areas under SSP2–4.5, with generally larger increases under the high-end SSP5–8.5 pathway, particularly by late century. Rising air temperature and declining relative humidity were the primary contributors to these increases. The ensemble mean simulated burn probability also increased over time across the four study areas, although wide confidence intervals indicated considerable intermodel uncertainty. Under extreme fire weather conditions, wind speed showed the strongest partial association with changes in burn probability (partial r = 0.70; partial R² = 48.5%), whereas the associations with air temperature and relative humidity were comparatively weaker. These findings indicate that warming and drying primarily increase the frequency of extreme fire weather, whereas wind speed strongly regulates potential fire spread and burn probability at a given location once extreme conditions develop. Integrating both thermodynamic and aerodynamic meteorological factors is therefore essential for assessing and managing future wildfire hazards.
abstract_keywords: "Extreme fire weather; Burning index; Burn probability; FARSITE; Southern Great Plains"
findings:
  - Warming and drying drive projected increases in extreme fire weather days.
  - Wind speed has the strongest association with burn probability changes.
  - Distinct meteorological drivers govern extreme fire weather frequency and burn probability.
hero:
  image: https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/Figure5.png
  alt: Burn probability maps for the four Southern Great Plains study areas across time periods and emission scenarios.
  caption: 'Simulated burn probability rises over time, especially under SSP5-8.5, with wide confidence intervals. Figure 5 from Zhang et al. (2026).'
stats:
  - label: Study sites, about 37,000 ha each
    value: "4"
  - label: Climate models
    value: "6"
  - label: Emission scenarios
    value: "2"
  - label: FARSITE simulations
    value: "820,800"
steps:
  - title: Downscale future weather
    text: Daily NEX-GDDP-CMIP6 projections from six models were given hourly detail using historical NLDAS-2 patterns.
  - title: Find extreme days
    text: Daily Burning Index (NFDRS v4) was computed, and days above the historical 95th percentile were counted as extreme fire weather.
  - title: Simulate fire spread
    text: FARSITE was run from random ignition points, using weather drawn from the extreme-day pool, to estimate burn probability.
  - title: Attribute the drivers
    text: Logistic regression decomposed changes in extreme-day frequency; partial correlation isolated each variable's link to burn probability.
results:
  - title: Frequency of extreme fire weather
    image: https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-09-08_15-10-04.png
    alt: Temporal trends in extreme fire weather frequency and the contribution of each meteorological driver.
    caption: Figure 3 from Zhang et al. (2026).
    text: Extreme fire weather days keep increasing, driven mainly by higher temperature and lower relative humidity.
  - title: Burn probability
    image: https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/figure6.png
    alt: Partial correlation coefficients between meteorological variables and burn probability.
    caption: Figure 6 from Zhang et al. (2026).
    text: Changes in wind speed show the strongest partial association with changes in burn probability.
---

## Reading the results

The direction of change is not surprising, but the size of it is uncertain. Most of that uncertainty comes from disagreement among the climate models, which agree on warming but diverge on relative humidity and especially wind speed. Hourly variation was transferred from historical weather, so the downscaling should be read as statistical, not as a projection of future sub-daily weather. Absolute burn probability depends on the quality of weather, terrain and fuel inputs; the relative spatial pattern is the more reliable signal.

## Citation {#citation}

Zhang, Q., Yang, J., Fang, S., Desjardins, A., Yang, H., Jiao, X., Zou, C. (2026). Different meteorological drivers govern future extreme fire weather frequency and burn probability in the Southern Great Plains. *Agricultural and Forest Meteorology*, 390, 111458. [Read the paper](https://doi.org/10.1016/j.agrformet.2026.111458).

```bibtex
@article{zhang2026fireweather,
  author = {Zhang, Quan and Yang, Jia and Fang, Shanmin and Desjardins, Alex and Yang, Haoxuan and Jiao, Xiaohao and Zou, Chris},
  title = {Different meteorological drivers govern future extreme fire weather frequency and burn probability in the Southern Great Plains},
  journal = {Agricultural and Forest Meteorology},
  year = {2026},
  volume = {390},
  pages = {111458},
  doi = {10.1016/j.agrformet.2026.111458}
}
```
