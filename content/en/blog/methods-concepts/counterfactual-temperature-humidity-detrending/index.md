---
title: "Geo Methods-Empirical Counterfactual Detrending for Temperature and Relative Humidity"
date: 2026-06-19
draft: false
math: true
translationKey: counterfactual-temperature-humidity-detrending
---

**Context**: Exploring how to construct counterfactual detrended series for long-term temperature and relative humidity records in meteorological attribution analysis—using a control-variable approach in simulation experiments to isolate how much a specific meteorological factor contributes to a phenomenon. Real-world attribution analyses also include precipitation, wind speed, and other variables, not just temperature and relative humidity. Because temperature and relative humidity interact most strongly (adjusting one can affect the other), this post focuses strictly on detrending these two variables.

---
First, let's clarify the definition of relative humidity:
$$RH = \frac{e_a}{e_s(T)} \times 100\%$$

- $e_a$ (actual vapor pressure): the absolute amount of water molecules actually present in the air. This is the true "moisture supply."
    
- $e_s(T)$ (saturation vapor pressure): the air's "maximum capacity" to hold water vapor. It is determined by temperature $T$ (the higher the temperature, the larger it gets).

Think of it with a "water cup model":

* $T$ sets the size of the cup—higher $T$, bigger cup.
* $e_a$ is the volume of water poured into the cup (actual vapor pressure).
* $RH$ is the percentage of the cup's capacity filled by water.
* So $RH$ is jointly governed by $e_a$ (actual vapor pressure) and $T$—which means whenever you change $T$, you have to change $RH$ too.

## Scenario 1: Detrending Temperature — Why Must Both T and RH Change?
**Scientific goal:** In this simulation experiment, we ask: *"What would have happened if there had been no warming over the past 40 years, while the atmosphere's actual moisture supply ($e_a$) stayed true to history?"*

**The logic:**
1. Once temperature is detrended (erasing the warming signal), $T$ drops, so $e_s(T)$ (saturation vapor pressure) must drop too.
2. Under a control-variable setup, this experiment isolates only the "warming" factor, so actual moisture supply ($e_a$) must stay unchanged.
3. The result: unchanged $e_a$ inside a shrinking $e_s(T)$ (the same amount of water poured into a smaller cup). Therefore, while detrending temperature, you also have to adjust $RH$ accordingly.

**Conclusion:** When controlling temperature, $RH$ must shift as well, because $RH$ itself is a thermodynamic response to $T$. Leaving $RH$ untouched would silently pull water vapor out of the atmosphere as you cool it—which is physically wrong.

## Scenario 2: Detrending Relative Humidity — Why Only Change RH and Not T?
Strictly speaking, the premise of Scenario 2 is a bit of a misnomer, though I'm keeping it framed this way to make the contrast stick.
### Key Point: Don't Detrend RH Directly
Because $RH$ is determined by both $e_a$ (actual vapor pressure) and $T$, detrending $RH$ directly leaves you unable to tell whether you stripped out the temperature signal or the moisture signal.

(Compare with Scenario 1: if you detrend temperature, you clearly removed the temperature signal.)

### The Right Way: To Detrend RH, Detrend $e_a$ Instead
**Scientific goal:** In this simulation experiment, we ask: *"What if ~~atmospheric circulation stayed unchanged~~ actual moisture supply ($e_a$) remained constant, while temperature $T$ rose as it actually did?"*

**The logic:**
1. Keep the real warming trend—leave the temperature series untouched, so $e_s(T)$ stays unchanged (same cup size).
2. Change $e_a$ (actual vapor pressure) by stripping out its long-term trend (whether increasing or decreasing).
3. The result: $e_s(T)$ stays the same while $e_a$ changes, so $RH$ adjusts accordingly.

**Conclusion:** In this control experiment, the core assumption is <u>preserving the real warming</u>, so the temperature series $T$ cannot move. What actually changes is the underlying absolute moisture $e_a$, and that change only shows up in meteorological inputs through updating $RH$.

## Quick Recap
Scenario 1: Manually change $T$, hold real $e_a$ fixed. $T$ changes directly, and $RH$ responds passively.

Scenario 2: Keep real $T$, force $e_a$ to change. $e_a$ changes directly, and $RH$ is still the passive response variable.

## How Do You Actually Run Counterfactual Detrending?
The notes below draw on AI suggestions and a bit of literature digging. I don't have much hands-on experience here yet, so take this as a starting reference.

The setup here is hourly meteorological data from 1979–2024.
The rough idea is to group by month and hour of day, then fit a Theil–Sen slope for each group.
(Fitting by hour preserves the diurnal cycle.)

Compute the slope within each group (each hour).

Then, using each year's offset from the center year multiplied by that slope, compute the target year's value:
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260619194536147.png)

**Takeaway:** A core principle of counterfactual simulation is *"remove only the target trend without disturbing the baseline climate."* Detrending should only strip out (or offset) the cumulative rate of change over time—it must never alter the study area's overall mean state across the study period.
For example:

|      | Before detrending | After detrending |
| ---- | ----------------- | ---------------- |
| Year 1 | 19              | 20               |
| Year 2 | 20              | 20               |
| Year 3 | 21              | 20               |
| Mean   | 20              | 20               |

In other words, after detrending, the mean temperature stays conserved—only the warming trend is removed.

## Related Literature
Williams, A. Park, et al. "Observed impacts of anthropogenic climate change on wildfire in California." *Earth's Future* 7.8 (2019): 892–910.

Figure 5 in this paper offers partial support, mentioning *"removal of linear temperature (T) and relative humidity."*
Because the formula above—$$T_{new} = T_{old} - \text{Slope} \times (\text{Year} - \text{Mean\_Year})$$—is essentially just linear trend removal.
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260619202228342.png)

Their methods section also notes:
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20260619202902668.png)
On the Butterworth filter, AI explained it as: *"By using this Butterworth-filter-based approach, the authors cleanly preserve the diurnal distribution (and even seasonal and interannual variability), while inevitably preserving the mean when constructing the counterfactual scenario."*

**Marginalia**: I pulled in this reference mainly to back up the need to *"remove only the target trend without disturbing the baseline climate (mean)."*

## Summary
I'm not fully certain about every detail in this post—I haven't worked much on constructing "meteorological counterfactual series," and the write-up is a little messy. Corrections and suggestions are very welcome.

In particular, regarding whether this formula is sound:
$$T_{new} = T_{old} - \text{Slope} \times (\text{Year} - \text{Mean\_Year})$$
Many papers describe the trend-removal step for counterfactual series from a very high level without getting into the weeds. Leaving it here for now, along with a few related papers for reference:

Williams, A. Park, et al. "Observed impacts of anthropogenic climate change on wildfire in California." *Earth's Future* 7.8 (2019): 892–910.

Philip, Sjoukje, et al. "A protocol for probabilistic extreme event attribution analyses." *Advances in Statistical Climatology, Meteorology and Oceanography* 6.2 (2020): 177–203.

Abatzoglou, John T., and A. Park Williams. "Impact of anthropogenic climate change on wildfire across western US forests." *Proceedings of the National Academy of Sciences* 113.42 (2016): 11770–11775.
