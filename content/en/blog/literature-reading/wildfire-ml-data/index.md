---
title: "Deep Read-Machine Learning for Wildfire Prediction, Data Is the Key"
date: 2026-12-13
draft: false
math: true
translationKey: wildfire-ml-data
---

**Context**: Sharing a paper that uses data-driven machine learning models to predict global wildfire activity. It evaluates whether purely data-driven approaches work and points out that obtaining high-quality datasets (especially fuel state) is key to improving predictive skill. Lots to learn from here—writing structure, figures, and more.

**Paper Info**: Di Giuseppe, F., McNorton, J., Lombardi, A., & Wetterhall, F. (2025). Global data-driven prediction of fire activity. Nature Communications, 16(1), 2918.

---

## Introduction

The authors note that fire is a complex process shaped by interconnected factors—fuel composition, weather conditions, ignition, and more—and many predictive models are still only regional.

Existing systems rely mostly on fire danger ratings, which lean too heavily on meteorology and fall short on both fuel and ignition.

Leaving fuel out of fire forecasts can lead to underestimating severity. The authors give a few examples: the "Alexandroupolis fire in Greece," "western Amazonia in 2023," and the "uncontrollable urban fire that raged across Los Angeles in 2025." For the 2025 LA fires, part of the story was fuel buildup from a preceding wet season—something danger ratings can't really capture.

**Marginalia**: Those examples—especially the 2025 LA fires—make the gap in current warning systems pretty clear. Fuel accumulation from the prior wet season was part of what drove that extreme event, yet weather-heavy fire danger systems struggle to pick up on shifts like that.

Next, they point out that global fire models rarely account for fuel not only because data are scarce, but also because even when data exist, linking fuel to fire occurrence through pure physical process models is tough.

Then they note that remote sensing has opened up unprecedented ways to monitor fires, xxx

**Marginalia**: No need to dwell on this part, though the phrasing here is worth studying for how to frame advances brought by remote sensing in a field.

In the final paragraph, they highlight:
* Machine learning is already widely used in wildfire science, yet "Global proof-of-concept AI predictive systems have mostly focused on reproducing <u>burned areas</u>"
* Analyses of feasibility, forecast skill, limitations, and key drivers for global, kilometer-scale fire activity systems are still in their early stages and remain thin
* Building on ECMWF's purely data-driven probabilistic fire system (operational since 2023, predicting fire probability anywhere on Earth at least a week ahead), the authors take a close look at the 2023 Canadian megafires and the 2025 Los Angeles devastation
* **The core question they want to answer:** Evaluate ECMWF forecast skill and ask whether predictability comes mostly from the training data or from the data-driven method itself
	* Specifically: <u>are current skill limits due to input data quality, or because traditional physical models lack the complexity to represent fire processes?</u>

**Marginalia**:  One way to read that question: once you push forecasts to global, kilometer scale, relying purely on explicit physics (mechanistic models) often blows up compute budgets—or forces simplifications that miss messy interactions. Data-driven models hunt for those high-dimensional nonlinear relationships in massive observations to test whether forecast error is hitting a **data bottleneck** or a **mechanistic/model-expression bottleneck**.

**Further marginalia**: On data-driven models finding high-dimensional nonlinear relationships to test whether errors hit a **data bottleneck** or a **mechanistic/model-expression bottleneck**—here's how AI explains it:
![PixPin_2026-12-13_17-03-44.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-12-13_17-03-44.png)

## Methods
### ML Setup
The target variable is Probability of Fire (PoF), following the authors' earlier GRL paper (second author): "A global probability‐of‐fire (PoF) forecast."

In that GRL paper, XGBoost came out on top overall, as shown below:
![image.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/20261215003611279.png)

Here, they add random forest and neural network baselines for comparison. Specific hyperparameters for each setup are laid out in the "ML infrastructures" section of the paper.
![PixPin_2026-12-15_00-40-07.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-12-15_00-40-07.png)

### Training Datasets
Details are in the paper; the training inputs span weather, fuel, and ignition:
![PixPin_2026-12-15_00-41-32.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-12-15_00-41-32.png)
### Target Dataset
In short, they use MODIS active fire detections (MCD14 v6.1) as the prediction target. I'll skip the rest of the details here—see the paper.

**Marginalia** Compared with other fire records, MODIS active fires are a solid choice, though still short next to ecosystems with multi-decade or century-scale fire return intervals. Fusing multi-sensor data, lengthening records, and bumping up resolution should help operational forecasts even more.

### Verification Metrics
Skipping the weeds for now—good to revisit when modeling. The paper defines each metric and explains why it's used:
* Correlation
* Brier score
* Logarithmic loss (Logloss)
* ROC and AUC
* Expected calibration error
* Reliability

**Marginalia**: Very useful reference for how to validate ML models and which metrics to pick.

## Fire Weather Index
This section introduces the FWI, the most common traditional fire danger index across global operational systems (EFFIS, GWIS, etc.).

For a fair apples-to-apples comparison with the data-driven forecasts, the authors generate a daily global 9 km FWI dataset for 2023 using matching inputs.

**Marginalia**: Mostly here to anchor evaluation—contrasting model-driven forecasts against conventional danger indices.
**Futher Marginalia**: In fuel-limited or heavily human-managed regions, weather-centric indices like FWI often struggle—probably a real knowledge gap.

## Result
### Result 1: Data as the Source of Wildfire Prediction
1. Comparing three ML algorithms, they set the best performer (XGBoost) to 1.0 and normalize the other combinations to that scale.
	* Takeaway 1: More complex isn't always better; mid-complexity XGBoost wins.

2. They run a "fire-triangle ablation," splitting inputs into Weather, Fuel, and Ignition and testing all 7 combinations (1 group, 2 groups, or all 3).
	* Takeaway 2: Covering the full fire triangle is what drives accuracy; globally, fuel is the strongest single factor.
	
	* Takeaway 3: Pairing any two categories cuts error loss sharply (around 3%–9%)—adding extra information pays off more than swapping in a heavier model.

Figure from this section: ![PixPin_2026-12-15_11-04-23.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-12-15_11-04-23.png)

**Marginalia**: Worth borrowing this presentation style—running multiple ML architectures and comparing performance across data configurations.

3. They also break down regional differences (blue = Weather, green = Fuel, yellow = Ignition, thin black line = all three):
	* Point 4: Ignition-dominated zones (yellow stands out), such as eastern Australia (E. Australia), where lightning drives much of the activity; in hyper-arid areas with almost no vegetation like the Sahara, fire is heavily suppressed, so the model leans on static/ignition proxies (human activity and lightning) to infer "almost never burns."
	
	* Point 5: Climate-limited zones like northwestern North America (N.W. North America), where dense forests mean fuel is rarely the bottleneck and weather decides whether fires take off—the exact regime FWI was originally built for. On the radar plots, blue (Weather) covers the largest footprint, even matching or beating the all-feature black line on Correlation and ECE.
	
	* Point 6: Globally, though, green (Fuel) is the most consistent standalone performer, largely because:
		* fuel already carries integrated memory of past weather
		* fuel-limited regions drive most global fire activity and the largest share of carbon emissions ("Fire activity in regions controlled by fuel account for the bulk of fire activity globally and are the largest source of carbon emissions")
![](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-12-15_11-13-26.png)

**Marginalia**: For "fuel-limited regions drive most global fire activity and carbon emissions," they cite Friedlingstein, P. et al., *Global carbon budget 2023*, Earth Syst. Sci. Data 15, 5301–5369 (2023). Figure S7 from that paper shows:
* Africa clearly leads global fire carbon emissions, anchored by savannas and grasslands—classic fuel-controlled landscapes
* By country, the steady baseline leaders are African nations like the Democratic Republic of the Congo, Angola, Zambia, and Mozambique, alongside Brazil—all tropical savanna/woodland-margin regimes shaped by fuel abundance and wet–dry seasonality

![PixPin_2026-12-15_11-37-54.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-12-15_11-37-54.png)

**Further marginalia**: I used to focus mostly on U.S. wildfires, but Africa, northern Australia, and Southeast Asia are the real hotspots. By biome, grassland and savanna fires account for roughly 95% of the remaining burned area.
![PixPin_2026-12-15_11-46-48.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-12-15_11-46-48.png)

![PixPin_2026-12-15_11-48-21.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-12-15_11-48-21.png)

### Result 2: Predicting Fire Activity Rather Than Wildfire Risk
Here the comparison pits traditional FWI against the purely data-driven approach. Key takeaways:
* Point 7: Because FWI is mostly meteorological, it can flag high danger in fuel-starved areas like the Sahara or the Tibetan Plateau where fires barely happen.
* Point 8: The data-driven approach avoids much of that trap because it doesn't learn those relationships from fire-free regions. Including all input groups beats weather alone.

Below: FWI, weather-only ML, all-factor ML, and 2023 MODIS-observed fire activity.
![PixPin_2026-12-15_12-04-07.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-12-15_12-04-07.png)

### Result 3: Predicting Extremes
An interesting angle here: fire ignition is highly stochastic, so in "deterministic (weather) process" systems—mainly FWI here—meeting weather thresholds triggers high danger and creates a systematic overprediction bias.

In that light, a probabilistic data-driven setup has a clear edge: accuracy is judged by whether predicted probabilities match real-world frequencies.

For example, if a 9 km cell burns once a year on average, its daily base rate is only ~0.3% ($1/365$), so predicting near-zero most days is actually right.

Weather-only models, however, tend to overpredict at high probabilities.

Adding fuel and ignition doesn't just lift skill; it <u>also raises confidence in the model's predictions</u>.

In operations, that matters even more because over-warning wastes resources.

In the figure below:
* Low-probability bins (0.5%–1.5%): All four input sets (All, Weather, Ignition, Fuel) sit mostly in pale yellow globally (GLO) and do well.
* High-probability bins:
	* Weather only (top right): Heavy deep orange and red—hot, dry weather alone pushes out extreme warnings and badly overshoots observed burn rates.
	* Adding fuel and ignition (All, top left): The GLO row stays mostly yellow-green across the board (near-zero bias), holding up without blowing up even at 6%.
	* What about the white cells? In Weather, regions like NWN (northwestern North America) and SAM (South America) drop out in the 4.5%–6.0% bins—weather alone can't support high-confidence probabilities there. Once fuel and ignition are included (All), those cells fill in with small bias, showing multi-source data boosts confidence at extreme levels.
![PixPin_2026-12-15_12-33-44.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-12-15_12-33-44.png)

**Marginalia 1**: Throughout Results 2 and 3, leaning on FWI to prove data-driven superiority has a slight catch: FWI originated in Canada's CFFDRS for forest landscapes and was later rolled out globally. Calling it out for high values in the Sahara is a bit of a stretch given its design scope—closer to "admitting limits in methods, claiming the upside in conclusions."

**Marginalia 2**: By contrast, U.S. NFDRS metrics like BI bake fuel into the core calculation, so traditional indices aren't blind to fuel across the board. If BI (or another fuel-aware model) were the benchmark, the "gain from adding fuel" claim in Results 2–3 would carry less weight.

**Marginalia 3**: Still, the Result 3 framing is sharp: ML doesn't just improve raw accuracy—it improves reliability (calibration between predicted probabilities and observed frequencies) and high-end confidence, cutting false-alarm risk in operations. That's a real strength of the paper.

**Marginalia 4**: Framing lower false-alarm risk inside a probabilistic setup is a great rhetorical move—you don't see it argued that often. Good papers need both a solid idea and disciplined framing.

### Case Studies
#### January 7, 2025 California Wildfires
FWI issues a broad regional danger signal, whereas the data-driven model incorporates fuel and human activity to sharpen where high risk actually clusters.

California fires are also shaped by "hydroclimate whiplash"—a wet spell followed quickly by a dry one accelerates fuel buildup and primes bigger dry-season burns. The data-driven model picks up that whiplash dynamic as well, shown below:
![PixPin_2026-12-15_15-34-55.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-12-15_15-34-55.png)

#### 2023 Canada Wildfires
The Canadian fires serve as a test of out-of-sample extremes.

Even though the 2023 season started unusually early and dwarfed anything in the training archive, feeding in the full set of drivers (weather + fuel + ignition) still captures the spatial footprint and overall intensity fairly well—with warnings up to 10 days out.

They also note accurate predictions even when smoke or cloud cover blinds MODIS. Take May 30, 2024: MODIS under-detected the event while other sensors (like VIIRS) showed much heavier burning, yet the model still anticipated the fire beneath the cover.

That holds up because training on global samples without systematic missingness lets the model infer underlying fires even when smoke or clouds block satellite views.
![PixPin_2026-12-15_15-43-42.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-12-15_15-43-42.png)

## Discussion
The authors argue that data-driven machine learning makes it possible to:
![PixPin_2026-12-17_15-40-38.png](https://01-ob-imageinbox-1316020729.cos.ap-nanjing.myqcloud.com/02-ob-CreatedInUS/PixPin_2026-12-17_15-40-38.png)

AI summary of that passage:
1. Learn "where it won't burn" even from the same weather inputs: FWI scores hot, dry conditions high (like the Sahara), whereas ML compares massive historical samples and implicitly learns suppression regimes like extreme aridity with almost no fires.

2. Bypass heavy mechanistic modeling to fuse fuel directly: Traditional physics models need intricate equations and parameterizations to link fuel load, moisture, and structure to fire activity; ML skips building that explicit scaffold and learns nonlinear links straight from multi-source fuel inputs.

3. Bring in human ignitions that lack clean physics: Power-line arcs, agricultural burning, arson, or accidental sparks resist conservation laws, but data-driven models can absorb static or statistical features (population density, road networks) naturally.

4. Lower upkeep and "self-evolve" over time: Surface flammability shifts with climate and land management (fire policy, ranching, farming). Retraining on fresh observations adapts a data-driven model relatively easily, whereas updating physics often demands costly field experiments (like prescribed burns) that rarely generalize globally.

They also note that **while data-driven models usually beat traditional physics models, their ceiling is still set by the quality and completeness of the inputs**.

Finally, fuel state is the single most important global predictor, yet global observations remain sparse or nonexistent—so most fuel layers still lean on physical process models before feeding ML. High-quality input data is decisive for forecasting fire activity.

**Marginalia**: On the fuel point at the end, the main fuel dataset here comes from McNorton, J. R., & Di Giuseppe, F. (2024), *A global fuel characteristic model and dataset for wildfire prediction*, Biogeosciences, 21(1), 279-300.

## Summary
The authors are at ECMWF. Historically, ECMWF ran the Global ECMWF Fire Forecast (GEFF) for global fire danger, anchored largely by fire weather indices.

The next-generation Probability of Fire (PoF) model here is essentially ML applied to wildfire forecasting—purely data-driven, with strong results. Despite ongoing "black box" criticisms, it holds real operational value.

ECMWF has also released a framework ([link](https://www.ecmwf.int/en/about/media-centre/science-blog/2026/build-your-own-probability-fire-model?utm_source=chatgpt.com)) for local adaptations. One caveat, though: indices like BI already build fuel considerations heavily into their design. Comparing solely against FWI gives the paper some methodological headroom; testing against BI or fuel-aware fire-behavior models is still needed.

That said, BI and several fire-behavior models struggle globally largely because fuel data aren't there. BI's supporting fuel inputs are mainly U.S.-centric, with no equivalent standardized parameter set elsewhere. (ps: NFDRS v4 simplifies fuel types substantially, which could open a path to broader global adoption.)

Methodologically, the novelty here is modest—most of the jump in skill comes from better datasets. Even with black-box caveats, operational utility is high, making advancing observations and high-quality surface datasets vital for understanding Earth-system processes.

On the writing side, there's plenty to take away. "Machine learning" and "deep learning" get overused as a badge of novelty, yet the authors' Results arguments land—especially showing that data-driven models are both accurate and steady (lower false alarms), and capturing hydroclimate whiplash behind the California fires. Habits like that in scientific writing matter just as much.
