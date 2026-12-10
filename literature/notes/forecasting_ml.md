# Statistical and machine-learning avalanche forecasting

PDFs: `literature/papers/forecasting_ml/`

## Topic overview

Data-driven avalanche forecasting started with nearest-neighbour (NN) tools in the 1980s-2000s (Swiss NXD/NXD2000, Scottish Cornice), which retrieve the most similar historical days and show the avalanches observed on them. Later work tested classification trees, SVMs and discriminant analysis on weather and manual snowpack data. These models hit a practical ceiling of roughly 70-90% accuracy and were rarely used operationally because weather-only inputs cannot represent snowpack stratigraphy (persistent weak layers), labels are noisy, and avalanche days are rare.

Since about 2020 the field has shifted to hybrid "model chains": a physical snow cover model (SNOWPACK or Crocus) runs on station or NWP data, and a machine-learning model (mostly random forests) maps the simulated stratigraphy and weather to a target. Switzerland (SLF) now runs three such models operationally: a danger-level RF (Pérez-Guillén et al. 2022, 2025), a layer instability RF and natural-avalanche model (Mayer et al. 2022, 2023), and a wet-snow activity RF (Hendrick et al. 2023). These reach about 70-78% agreement with published danger levels, close to the estimated consistency of human forecasts (75-81%), and Techel et al. (2025) show their discriminatory skill against real avalanche events is near that of human forecasts. Open problems are persistent-weak-layer situations, spatial upscaling to regions (Maissen et al. 2024), rare-event evaluation (very low precision for occurrence prediction), noisy labels, and transfer to other snow climates. Peer-reviewed US work is limited to highway-corridor classification trees (Alaska, Montana); no published CAIC/Colorado ML forecasting model was found.

## Papers

### 1. Pérez-Guillén et al. 2022: RF danger-level prediction (Switzerland)
- **Citation:** Pérez-Guillén, C., Techel, F., Hendrick, M., Volpi, M., van Herwijnen, A., Olevski, T., Obozinski, G., Pérez-Cruz, F., and Schweizer, J. (2022). Data-driven automated predictions of the avalanche danger level for dry-snow conditions in Switzerland. *Nat. Hazards Earth Syst. Sci.*, 22, 2031-2056.
- **DOI:** https://doi.org/10.5194/nhess-22-2031-2022
- **PDF:** `PerezGuillen2022_DangerLevelML.pdf`
- **Methods:** Two random forest classifiers. RF1 trained on published bulletin danger levels; RF2 trained on a quality-controlled subset of labels to reduce label noise.
- **Data:** 20+ winters of IMIS automated weather station data (stations near starting-zone elevation) plus SNOWPACK simulations at each station.
- **Key findings:** Accuracy 74-76% (RF1) and 72-78% (RF2), similar to human forecast consistency. Simulated snowpack features add value over weather alone. Dry-snow only.
- **Relevance to Colorado project:** The template for a danger-level classifier using SNOTEL/CAIC stations plus SNOWPACK. Dataset (EnviDat) and code are public for benchmarking.

### 2. Pérez-Guillén et al. 2025: live testing and SHAP explainability
- **Citation:** Pérez-Guillén, C., Techel, F., Volpi, M., and van Herwijnen, A. (2025). Assessing the performance and explainability of an avalanche danger forecast model. *Nat. Hazards Earth Syst. Sci.*, 25, 1331-1351.
- **DOI:** https://doi.org/10.5194/nhess-25-1331-2025
- **PDF:** `PerezGuillen2025_DangerModelExplainability.pdf`
- **Methods:** Operational evaluation of the 2022 RF in nowcast (measured inputs) and forecast (NWP-driven) mode; SHAP values to explain global and individual predictions.
- **Data:** Swiss 2020-2021 live-testing season, IMIS stations, SNOWPACK, NWP.
- **Key findings:** About 70% agreement with published danger levels, equal in nowcast and forecast mode. Good across aspects and elevations, weaker during persistent weak layer periods. SHAP made the model usable for forecasters.
- **Relevance to Colorado project:** Colorado's continental snowpack is dominated by persistent weak layers, exactly where this model is weakest. SHAP is a good way to show drivers in a Shiny app.

### 3. Mayer et al. 2022: RF instability model on SNOWPACK profiles
- **Citation:** Mayer, S., van Herwijnen, A., Techel, F., and Schweizer, J. (2022). A random forest model to assess snow instability from simulated snow stratigraphy. *The Cryosphere*, 16, 4593-4615.
- **DOI:** https://doi.org/10.5194/tc-16-4593-2022
- **PDF:** `Mayer2022_InstabilityRF.pdf`
- **Methods:** RF classifier labelling each simulated layer stable/unstable; 6 of 34 candidate layer features kept (e.g. grain size, viscous deformation rate, critical cut length, penetration depth). Outputs a per-layer instability probability.
- **Data:** 742 observed Swiss profiles with rutschblock tests matched to SNOWPACK simulations; validation on 121 profiles and 5 winters of Davos avalanche days.
- **Key findings:** 88% accuracy with manually chosen weak layers, 93% when picking the layer with highest probability. 69% of avalanche days and 75% of non-avalanche days correctly classified.
- **Relevance to Colorado project:** Directly portable layer-level instability index (Python code plus R interface via `sarp.snowprofile.pyface`). Can be applied to SNOWPACK runs at Colorado SNOTEL sites.

### 4. Mayer et al. 2023: natural dry-snow avalanche probability
- **Citation:** Mayer, S., Techel, F., Schweizer, J., and van Herwijnen, A. (2023). Prediction of natural dry-snow avalanche activity using physics-based snowpack simulations. *Nat. Hazards Earth Syst. Sci.*, 23, 3445-3465.
- **DOI:** https://doi.org/10.5194/nhess-23-3445-2023
- **PDF:** `Mayer2023_NaturalAvalancheActivity.pdf`
- **Methods:** Uses the 2022 instability model output on virtual slopes to build an avalanche-day predictor and avalanche-size estimators; compared with new-snow benchmark models.
- **Data:** Swiss avalanche observations, SNOWPACK runs at AWS, 21 years of reanalysed regional danger levels.
- **Key findings:** Stratigraphy-based predictor beat new-snow benchmark (F1 0.71 vs 0.65 on independent data). Predicted probability and size increase with danger level.
- **Relevance to Colorado project:** Shows the benchmark to beat: always compare ML models against a simple new-snow (HN24/HN72) baseline.

### 5. Hendrick et al. 2023: wet-snow avalanche activity RF
- **Citation:** Hendrick, M., Techel, F., Volpi, M., Olevski, T., Pérez-Guillén, C., van Herwijnen, A., and Schweizer, J. (2023). Automated prediction of wet-snow avalanche activity in the Swiss Alps. *Journal of Glaciology*, 69(277), 1365-1378.
- **DOI:** https://doi.org/10.1017/jog.2023.24
- **PDF:** `Hendrick2023_WetSnowActivity.pdf` (open access)
- **Methods:** Aspect-dependent RF; target restricted to clearly active or clearly inactive days to reduce label noise. Nowcast and NWP-driven forecast mode.
- **Data:** 124 Swiss AWS, 20 years; SNOWPACK on 38 degree slopes for 4 aspects; manual avalanche observations. Data on EnviDat.
- **Key findings:** F1 about 0.8 in both modes; captures onset and end of wet-snow periods.
- **Relevance to Colorado project:** Spring wet-slab cycles in Colorado; the "drop ambiguous days" labelling trick is useful for noisy CAIC observation data.

### 6. Maissen et al. 2024: RAvaFcast regional pipeline
- **Citation:** Maissen, A., Techel, F., and Volpi, M. (2024). A three-stage model pipeline predicting regional avalanche danger in Switzerland (RAvaFcast v1.0.0): a decision-support tool for operational avalanche forecasting. *Geosci. Model Dev.*, 17, 7569-7593.
- **DOI:** https://doi.org/10.5194/gmd-17-7569-2024
- **PDF:** `Maissen2024_RAvaFcast.pdf`
- **Methods:** (1) RF classification at stations, (2) Gaussian-process interpolation with terrain features to a dense grid, (3) elevation-based aggregation to warning regions.
- **Data:** Swiss danger-level dataset (EnviDat 330), terrain data, published bulletins.
- **Key findings:** Mean day accuracy about 66% (70% for the Alps) against human regional forecasts; limited by classifier accuracy and station density.
- **Relevance to Colorado project:** Closest analogue to building CAIC-zone danger maps from sparse SNOTEL points. Kriging/GP step maps to `gstat` or `terra` workflows in R.

### 7. Techel et al. 2025: model vs human forecast skill
- **Citation:** Techel, F., Purves, R. S., Mayer, S., Schmudlach, G., and Winkler, K. (2025). Can model-based avalanche forecasts match the discriminatory skill of human danger-level forecasts? A comparison from Switzerland. *Nat. Hazards Earth Syst. Sci.*, 25, 3333-3353.
- **DOI:** https://doi.org/10.5194/nhess-25-3333-2025
- **PDF:** `Techel2025_ModelVsHumanForecasts.pdf`
- **Methods:** Regression kriging (elevation predictor) of three operational models; "event ratios" (avalanche frequency at locations vs a random reference set) to assess discrimination.
- **Data:** 3 seasons (2022/23-2024/25) of real-time predictions; 2,977 natural and 1,223 human-triggered dry-slab avalanches; 709 reference grid points.
- **Key findings:** Models nearly match human discriminatory skill; humans slightly better for natural avalanches, mostly not significant. Event ratio is a useful verification metric for rare events.
- **Relevance to Colorado project:** Good evaluation design for rare events using CAIC avalanche observations against a random background sample, rather than accuracy on danger labels.

### 8. van Herwijnen et al. 2023 (ISSW): Swiss operational data-driven models
- **Citation:** van Herwijnen, A., Mayer, S., Pérez-Guillén, C., Techel, F., Hendrick, M., and Schweizer, J. (2023). Data-driven models used in operational avalanche forecasting in Switzerland. *Proceedings, International Snow Science Workshop*, Bend, Oregon, 2023.
- **URL:** https://arc.lib.montana.edu/snow-science/objects/ISSW2023_P1.33.pdf
- **PDF:** `vanHerwijnen2023_ISSW_OperationalModels.pdf`
- **Methods:** Overview of the three SLF models (danger level, instability/natural avalanche, wet snow).
- **Data:** Swiss AWS, SNOWPACK, NWP.
- **Key findings:** Typical accuracy about 75%; equally good in nowcast and forecast mode; forecasters gave positive feedback after 3 seasons.
- **Relevance to Colorado project:** Short practical summary of the full model chain; good starting point for architecture.

### 9. Viallon-Galinier et al. 2023: stability indices plus RF (French Alps)
- **Citation:** Viallon-Galinier, L., Hagenmuller, P., and Eckert, N. (2023). Combining modelled snowpack stability with machine learning to predict avalanche activity. *The Cryosphere*, 17, 2245-2260.
- **DOI:** https://doi.org/10.5194/tc-17-2245-2023
- **PDF:** `ViallonGalinier2023_StabilityRF.pdf`
- **Methods:** RF on S2M/Crocus snow cover simulations plus mechanical stability indices and their time derivatives, at elevation/aspect resolution of avalanche paths. Leave-one-season-out evaluation, ROC, confusion matrices.
- **Data:** Haute-Maurienne, French Alps, 1960-2018; EPA avalanche path observations.
- **Key findings:** Stability indices raise detection from about 65% to 76%, but only about 3.3% of predicted avalanche situations are observed (very low precision), showing the rare-event problem.
- **Relevance to Colorado project:** Honest benchmark of how hard path-scale occurrence prediction is; report precision, not just hit rate.

### 10. Sielenou et al. 2021: RF with class balancing (French Alps)
- **Citation:** Dkengne Sielenou, P., Viallon-Galinier, L., Hagenmuller, P., Naveau, P., Morin, S., Dumont, M., Verfaillie, D., and Eckert, N. (2021). Combining random forests and class-balancing to discriminate between three classes of avalanche activity in the French Alps. *Cold Regions Science and Technology*.
- **DOI:** https://doi.org/10.1016/j.coldregions.2021.103276
- **PDF:** not downloaded (paywalled; HAL copy hal-03433337 returned a server error)
- **Methods:** RF with class balancing for 3 ordinal activity classes (none, moderate, high); variable importance clustering of massifs.
- **Data:** 50+ years of daily avalanche observations in 23 French Alps massifs; S2M reanalysis.
- **Key findings:** Class balancing is needed for rare high-activity days; important variables agree with expert knowledge; massif clusters match known regional differences.
- **Relevance to Colorado project:** Ordinal multi-class framing and class balancing fit CAIC zones with very uneven activity.

### 11. Eiselt and Graversen 2025: danger level in northern Norway
- **Citation:** Eiselt, K.-U. and Graversen, R. G. (2025). Predicting avalanche danger in northern Norway using statistical models. *The Cryosphere*, 19, 1849-1871.
- **DOI:** https://doi.org/10.5194/tc-19-1849-2025
- **PDF:** `Eiselt2025_NorwayDangerRF.pdf`
- **Methods:** RF (scikit-learn) with SMOTE oversampling; season-based train/test split (random splits inflate accuracy due to autocorrelation); 4-class and binary targets.
- **Data:** Norwegian warning service danger levels 2016-2024 for 5 regions; NORA3 3 km reanalysis; seNorge snow model.
- **Key findings:** Binary 76%, 4-level 57%; most errors within one level. Multi-day new snow and wind most important. Hindcast 1970-2024 shows climate trends in avalanche days.
- **Relevance to Colorado project:** Shows a workable approach with gridded reanalysis instead of station SNOWPACK runs; also a route to climate-trend analysis of avalanche danger in Colorado.

### 12. Gauthier et al. 2025: ML with NWP in eastern Canada
- **Citation:** Gauthier, F., Laliberté, J., and Meloche, F. (2025). Assessing the predictive capability of several machine learning algorithms to forecast snow avalanches using numerical weather prediction model in eastern Canada. *Nat. Hazards Earth Syst. Sci.*, 25, 5033-5053.
- **DOI:** https://doi.org/10.5194/nhess-25-5033-2025
- **PDF:** `Gauthier2025_MLwithNWP.pdf`
- **Methods:** Logistic regression, classification trees, RF, MLP; RFE-CV feature selection; 4-variable expert model; F1, precision, false alarm rate, AUC.
- **Data:** Road 132, Gaspésie, Québec; transport ministry avalanche records 2003-2020; one weather station; HRDPS NWP at 24/48 h.
- **Key findings:** All models F1 about 0.4, similar to human Avalanche Québec forecasts. A 4-variable expert model performed almost as well. With NWP inputs F1 fell to about 0.3, mainly due to precipitation underestimation.
- **Relevance to Colorado project:** Simple models are competitive; NWP precipitation error is a main bottleneck for true forecasting (relevant for HRRR in the Colorado Rockies).

### 13. Sharma et al. 2023: neural network for danger level
- **Citation:** Sharma, V., Kumar, S., and Sushil, R. (2023). A neural network model for automated prediction of avalanche danger level. *Nat. Hazards Earth Syst. Sci.*, 23, 2523-2530.
- **DOI:** https://doi.org/10.5194/nhess-23-2523-2023
- **PDF:** `Sharma2023_NNDangerLevel.pdf`
- **Methods:** Feed-forward neural network (30 inputs, 5 outputs) compared with RF.
- **Data:** Swiss quality-controlled dataset from Pérez-Guillén et al. (2022), 182 stations, 1997-2017.
- **Key findings:** 76.5% validation accuracy, similar to RF. No clear gain from neural nets on tabular data.
- **Relevance to Colorado project:** Suggests RF/gradient boosting is enough for tabular station data; neural nets not worth the complexity early on.

### 14. Fromm and Schönberger 2024 (ISSW): ML warning maps (Austria)
- **Citation:** Fromm, R. and Schönberger, C. (2024). Generating maps for operational avalanche warning with machine learning algorithms. *Proceedings, International Snow Science Workshop*, Tromsø, Norway, 2024.
- **URL:** https://arc.lib.montana.edu/snow-science/objects/ISSW2024_P1.17.pdf
- **PDF:** `Fromm2024_ISSW_AustrianMLMaps.pdf`
- **Methods:** RF, SVM, nearest neighbour and multi-output classifiers; best algorithm chosen per target.
- **Data:** INCA nowcast, AROME NWP, SNOWGRID-CL 1 km snow depth, topography.
- **Key findings:** Gridded 2.5-day maps of danger level, avalanche problems, ECT stability and incident trend; developed with forecaster feedback.
- **Relevance to Colorado project:** Fully gridded approach (no station SNOWPACK) that matches a raster/`terra` workflow and a map-based risk visualization.

### 15. Schirmer et al. 2009: statistical forecasting with simulated snow cover (classic)
- **Citation:** Schirmer, M., Lehning, M., and Schweizer, J. (2009). Statistical forecasting of regional avalanche danger using simulated snow-cover data. *Journal of Glaciology*, 55(193), 761-768.
- **DOI:** https://doi.org/10.3189/002214309790152429
- **PDF:** `Schirmer2009_StatisticalForecasting.pdf` (author copy, WSL)
- **Methods:** Variable selection plus classification trees and nearest neighbours on SNOWPACK output.
- **Data:** Davos region, SNOWPACK runs, regional danger levels, dry-snow conditions.
- **Key findings:** Cross-validated hit rate 73%; simulated stratigraphy variables improve over weather-only models.
- **Relevance to Colorado project:** Early proof that the SNOWPACK plus statistics idea works.

### 16. Gassner and Brabec 2002: nearest-neighbour models NXD2000 / NXD-REG (classic)
- **Citation:** Gassner, M. and Brabec, B. (2002). Nearest neighbour models for local and regional avalanche forecasting. *Nat. Hazards Earth Syst. Sci.*, 2, 247-253.
- **DOI:** https://doi.org/10.5194/nhess-2-247-2002
- **PDF:** `Gassner2002_NearestNeighbour.pdf`
- **Methods:** Nearest neighbours: return the 10 most similar historical days; regional version applied to 60 observer stations and mapped.
- **Data:** Swiss observer station weather and snow data, avalanche observations, danger levels.
- **Key findings:** Regional model reproduced official danger level on about 52% of days; local tool valued by forecasters for analog reasoning.
- **Relevance to Colorado project:** Analog ("similar past days") retrieval is simple to build in R and is very interpretable for a visualization tool.

### 17. Pozdnoukhov et al. 2008: SVMs vs nearest neighbours (classic)
- **Citation:** Pozdnoukhov, A., Purves, R. S., and Kanevski, M. (2008). Applying machine learning methods to avalanche forecasting. *Annals of Glaciology*, 49, 107-113.
- **DOI:** https://doi.org/10.3189/172756408787814870
- **PDF:** `Pozdnoukhov2008_MLAvalancheForecasting.pdf`
- **Methods:** Support vector machines compared with NN; categorical and probabilistic forecasts; spatial forecast test.
- **Data:** Lochaber, Scotland, observational weather/snow and avalanche records.
- **Key findings:** SVMs comparable to NN and handle high-dimensional inputs better; spatial forecasting promising but immature.
- **Relevance to Colorado project:** Historical context for the move from analog methods to ML.

### 18. Hendrikx, Murphy and Onslow 2014: classification trees, Seward Highway (US)
- **Citation:** Hendrikx, J., Murphy, M., and Onslow, T. (2014). Classification trees as a tool for operational avalanche forecasting on the Seward Highway, Alaska. *Cold Regions Science and Technology*, 97, 113-120.
- **DOI:** https://doi.org/10.1016/j.coldregions.2013.08.009
- **PDF:** not downloaded (paywalled). Companion paper downloaded: `Murphy2014_ISSW_SewardStatTool.pdf` (Murphy, M. and Hendrikx, J. (2014). Operational use of a statistical forecasting tool on the Seward Highway, Alaska. *Proc. ISSW 2014*, Banff. https://arc.lib.montana.edu/snow-science/item/2097)
- **Methods:** Classification trees with misclassification costs; dual-tree model used operationally.
- **Data:** 28 years of weather, snowpack and avalanche records, 4,500+ avalanches on 100+ paths.
- **Key findings:** 0.77-0.94 avalanche-day accuracy depending on cost settings using 3 predictors (72 h water, 24 h max temperature, 72 h mean max temperature). Lower skill out of sample. More useful to call the end of a cycle than its onset. Notes an 80-90% "statistical ceiling".
- **Relevance to Colorado project:** Best US operational example; CDOT highway path programs in Colorado have similar data.

### 19. Peitzsch et al. 2012: wet slab and glide avalanches, Glacier National Park (US)
- **Citation:** Peitzsch, E. H., Hendrikx, J., Fagre, D. B., and Reardon, B. (2012). Examining spring wet slab and glide avalanche occurrence along the Going-to-the-Sun Road corridor, Glacier National Park, Montana, USA. *Cold Regions Science and Technology*.
- **DOI:** https://doi.org/10.1016/j.coldregions.2012.01.012
- **PDF:** not downloaded (paywalled)
- **Methods:** Classification tree (CART).
- **Data:** 2003-2011 weather, snowpack, lysimeter and avalanche records, Going-to-the-Sun Road.
- **Key findings:** 82% accuracy on 2011 but failed entirely on 2012, an example of poor transfer across seasons. Air temperature and settlement most important.
- **Relevance to Colorado project:** Cautionary US Rockies example: always test on held-out seasons.

## Methods and tools worth adopting
- **Swiss danger-level dataset and code:** EnviDat https://doi.org/10.16904/envidat.330; code https://renkulab.io/gitlab/deapsnow/ and https://gitlabext.wsl.ch/perezg/deapsnow_live_v1. Use as a benchmark and to test transfer.
- **Instability RF (Mayer 2022):** Python at https://gitlabext.wsl.ch/mayers/random_forest_snow_instability_model; R interface `sarp.snowprofile.pyface` (https://bitbucket.org/sfu-arp/sarp.snowprofile.pyface). Datasets EnviDat 351, 425.
- **RAvaFcast pipeline:** Zenodo https://doi.org/10.5281/zenodo.10521973.
- **Wet-snow dataset (Hendrick 2023):** on EnviDat/opendata.swiss.
- **SNOWPACK** (SLF, open source) driven by SNOTEL or HRRR forcing to create stratigraphy features. SFU `sarp.snowprofile` R packages for reading and aggregating profiles.
- **R modelling:** `ranger` or `tidymodels` (RF, boosted trees), `themis` for SMOTE/class balancing, `fastshap`/`shapviz` or `DALEX` for SHAP, `gstat`/`terra` for regression kriging and raster outputs, `yardstick` for F1, PR-AUC, Brier score.
- **Evaluation practice:** leave-one-season-out CV (not random splits); report precision, F1, PR-AUC and false alarm rate, not only accuracy; compare to a new-snow baseline and to the human bulletin; event ratios (Techel 2025) for rare events; drop ambiguous labels (Hendrick 2023).
- **Analog retrieval:** k-NN "similar past days" view is simple and interpretable for a Shiny app.

## Open gaps
- No peer-reviewed ML danger or activity model for Colorado or any CAIC zone was found; CAIC ML use is only reported in trade press.
- Persistent weak layer situations remain the weak spot of all danger-level models, and these dominate Colorado's continental snowpack.
- Transfer of Swiss models to other snow climates and to sparser station networks is untested.
- Labels (bulletin danger levels, observed avalanches) are noisy and biased by observation effort; few studies correct for reporting bias.
- NWP precipitation error limits forecast mode skill in complex terrain.
- Spatial upscaling from points to regions/grids is still early (one GMD pipeline, one ISSW map study).
- Little work on deep learning with sequence or gridded inputs beyond simple feed-forward nets; no clear gain shown yet on tabular data.
- No dedicated, recent peer-reviewed review paper on ML avalanche forecasting was found; Viallon-Galinier et al. (2023) and Pérez-Guillén et al. (2022) have the best literature sections.
