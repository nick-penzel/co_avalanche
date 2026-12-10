# Avalanche Risk Frameworks, Risk Communication, Human Factors, and Remote Sensing

PDFs: `literature/papers/risk_viz_remote_sensing/`

## Overview

North American avalanche forecasting rests on the Conceptual Model of Avalanche Hazard (CMAH): hazard is built from avalanche problem type, location (aspect/elevation), likelihood, and destructive size, then summarized as a 5-level danger rating on the North American Public Avalanche Danger Scale (revised 2010). The danger scale describes hazard, not risk. Risk adds exposure (who is in the terrain, how often, where) and vulnerability. For roads, the Avalanche Hazard Index (AHI) and probability-of-death equations turn path frequency and traffic into quantitative risk. For backcountry users, recent work combines GPS tracks (exposure) with accident records to estimate risk per danger level and per aspect/elevation "core zone".

User studies (Engeset, Fisher, Morgan, Haegeli group at SFU) show that many users read the danger scale as linear when hazard actually grows roughly exponentially, that the aspect-elevation rose is the most readable spatial graphic, and that plain-language travel advice helps less-trained users most. Human-factors work (McCammon heuristic traps, Avaluator) frames how decision aids should look. On the observation side, satellite mapping gives spatially complete avalanche inventories: very high resolution optical (SPOT 6/7) detects most avalanches size 2+ in sunlit terrain, while free Sentinel-1 SAR reliably catches mainly large (size 3+) avalanches but works in any weather. Deep learning (U-Net/FCN on SAR, DeepLabV3+ on SPOT) now approaches the agreement between human experts.

---

## 1. Hazard frameworks and the danger scale

### Statham et al. 2018. A conceptual model of avalanche hazard
- Citation: Statham, G., Haegeli, P., Greene, E., Birkeland, K., Israelson, C., Tremper, B., Stethem, C., McMahon, B., White, B., Kelly, J. (2018). A conceptual model of avalanche hazard. Natural Hazards 90(2), 663-691.
- DOI: https://doi.org/10.1007/s11069-017-3070-5
- PDF: not downloaded. Article is open access (OpenAlex: hybrid OA) but Springer blocked the automated request; download manually from the DOI. Companion 2010 ISSW poster downloaded: `Statham2010_ConceptualModelAvalancheHazard_ISSW.pdf`
- Methods: Expert consensus framework developed by Canadian and US forecasters and researchers.
- Data: None (conceptual), built on operational practice.
- Key findings: Hazard assessment follows four questions: (1) what avalanche problem type(s) exist, (2) where are they (aspect, elevation, terrain), (3) how likely are avalanches (sensitivity to triggers x spatial distribution), (4) how big will they be (destructive size). Hazard = likelihood x consequence (size). Defines the avalanche problem types (loose dry, loose wet, storm slab, wind slab, persistent slab, deep persistent slab, wet slab, glide, cornice) and links the assessment to the danger rating. Applies to all forecasting operations.
- Relevance to Colorado project: CAIC forecasts use CMAH problem types and likelihood/size; this is the schema to model (target variables per problem type, aspect, elevation band) and to display in the app.

### Statham et al. 2010. The North American Public Avalanche Danger Scale
- Citation: Statham, G., Haegeli, P., Birkeland, K., Greene, E., Israelson, C., Tremper, B., Stethem, C., McMahon, B., White, B., Kelly, J. (2010). The North American Public Avalanche Danger Scale. Proceedings ISSW 2010, Squaw Valley, CA, 117-123.
- URL: https://arc.lib.montana.edu/snow-science/item/353
- PDF: `Statham2010_NorthAmericanDangerScale.pdf`
- Methods: Revision of the 1994 scale using risk communication and warning-system design principles.
- Data: 15 years of practical experience with the old Canadian and US scales; forecaster working group (2005-2010).
- Key findings: Unified US/Canada scale for 2010/11. Adds "likelihood of avalanches" and "avalanche size and distribution" to each level, plus travel advice; fixes poor clarity in low probability/high consequence conditions. Explicitly says the danger rating is not a risk evaluation; users control exposure and vulnerability.
- Relevance to Colorado project: Defines the ordinal 1-5 target variable and the official colors/icons. Any risk layer in the app should keep the "danger is not risk" distinction.

### Morgan et al. 2023. A user perspective on the avalanche danger scale
- Citation: Morgan, A., Haegeli, P., Finn, H., Mair, P. (2023). A user perspective on the avalanche danger scale - insights from North America. Natural Hazards and Earth System Sciences 23, 1719-1742.
- DOI: https://doi.org/10.5194/nhess-23-1719-2023
- PDF: `Morgan2023_UserPerspectiveDangerScale.pdf`
- Methods: Online survey (2019); recall of the 5 levels; slider-based perceived severity analysed with growth mixture models; usage analysed with latent class analysis; conditional inference trees for user background.
- Data: 3,195 usable responses (54.6% US, 45.2% Canada).
- Key findings: ~70% recalled all five levels in order. ~65% perceive the scale as linear, while the hazard increases roughly exponentially. >90% avoid the backcountry at Extreme, ~62% stay home at High. Less-trained, less-engaged users lean most on the rating. Recommends emphasizing non-linearity in education and graphics and strengthening actionable advice.
- Relevance to Colorado project: A color ramp alone implies equal steps between levels. Consider visual encodings (non-linear legend, risk multipliers) that convey the jump from Moderate to Considerable.

## 2. Quantitative risk (hazard x exposure x vulnerability)

### Hendrikx and Owens 2008. Modified avalanche risk equations for waiting traffic
- Citation: Hendrikx, J., Owens, I. (2008). Modified avalanche risk equations to account for waiting traffic on avalanche prone roads. Cold Regions Science and Technology 51(2-3), 214-218.
- DOI: https://doi.org/10.1016/j.coldregions.2007.04.011
- PDF: not downloaded (paywalled)
- Methods: Extends the probability of death for individuals (PDI) equations to include vehicles stopped behind a first avalanche or a closure.
- Data: Milford Road, New Zealand.
- Key findings: Including waiting traffic raises individual and collective risk on an uncontrolled road considerably, though comparison with actual encounters suggests the equations may overestimate risk. Pre-2010 but the standard reference for road risk equations.
- Relevance to Colorado project: Template for road-corridor risk (I-70, US-550, Berthoud and Loveland Passes): risk = path frequency x traffic exposure x vulnerability.

### Hamre et al. 2023. Statewide application of the Avalanche Hazard Index
- Citation: Hamre, D., Hendrikx, J., Wilbur, C., Jones, A. (2023). Statewide application of the Avalanche Hazard Index. Proceedings ISSW 2023, Bend, OR.
- URL: https://arc.lib.montana.edu/snow-science/objects/ISSW2023_O13.01.pdf
- PDF: `Hamre2023_StatewideAvalancheHazardIndex.pdf`
- Methods: AHI (Schaerer 1989) with updated inputs ("Consultants' Best Estimate"), including waiting traffic and secondary encounter probability; compares artillery vs Remote Avalanche Control Systems.
- Data: Alaska state highways: 16 highways, 292 paths, 265 miles of exposed road.
- Key findings: Standardized AHI inputs allow path-by-path and program-wide comparison of mitigation options; updated inputs describe modern risk better.
- Relevance to Colorado project: Directly portable to CDOT corridors. Lead to follow up: CDOT research report 1995-17 on the AHI for Colorado highways (https://www.codot.gov/programs/research/reports/1995-research-reports/ahi.pdf, not reviewed here).

### Winkler et al. 2021. Forecast danger vs risk taken by backcountry skiers
- Citation: Winkler, K., Schmudlach, G., Degraeuwe, B., Techel, F. (2021). On the correlation between the forecast avalanche danger and avalanche risk taken by backcountry skiers in Switzerland. Cold Regions Science and Technology 188, 103299.
- DOI: https://doi.org/10.1016/j.coldregions.2021.103299
- PDF: `Winkler2021_RiskTakenBackcountrySkiers.pdf` (CC BY, hosted by SLF)
- Methods: Risk = accidents / exposure. Exposure from GPS track points in potential avalanche terrain, stratified by danger level and by whether the point falls in the forecast "core zone" (critical aspects and elevations).
- Data: 784 reported accidents and >2.1 million GPS movement points in avalanche terrain, 14 winters.
- Key findings: Risk increases about 4x from Low to Moderate and again from Moderate to Considerable. Inside the core zone, risk is ~6x higher than outside. Proposes a risk-based decision framework that weights elevation more and aspect less than earlier rule-based methods.
- Relevance to Colorado project: Gives empirical risk multipliers for a "relative risk" layer: danger level x in/out of forecast aspect-elevation zone x terrain class. Same method could be repeated with Colorado GPS tracks and CAIC accident data.

## 3. Bulletin communication and visualization

### Engeset et al. 2018. Communicating public avalanche warnings - what works?
- Citation: Engeset, R. V., Pfuhl, G., Landrø, M., Mannberg, A., Hetland, A. (2018). Communicating public avalanche warnings - what works? Natural Hazards and Earth System Sciences 18, 2537-2559.
- DOI: https://doi.org/10.5194/nhess-18-2537-2018
- PDF: `Engeset2018_CommunicatingAvalancheWarnings.pdf`
- Methods: Web survey testing presentation modes of the Varsom.no (Norway) bulletin. 110 forecasters defined the intended message; user answers scored with a "comprehension effectiveness score".
- Data: 110 experts, 264 users.
- Key findings: Users find the service useful, but comprehension depends on user competence and scenario complexity; complex situations (e.g. persistent problems) are understood worst. Gives design recommendations.
- Relevance to Colorado project: The comprehension score method is a cheap way to user-test the Shiny app against forecaster intent.

### Fisher et al. 2021. Presentation of spatial hazard information
- Citation: Fisher, K. C., Haegeli, P., Mair, P. (2021). Impact of information presentation on interpretability of spatial hazard information: lessons from a study in avalanche safety. Natural Hazards and Earth System Sciences 21, 3219-3242.
- DOI: https://doi.org/10.5194/nhess-21-3219-2021
- PDF: `Fisher2021_SpatialHazardInfoPresentation.pdf`
- Methods: Online experiment; users ranked routes by exposure to avalanche problems with three aspect/elevation graphic formats; mixed-effects models in R (accuracy, time, rating).
- Data: 3,056 participants, 12,224 tasks. Data and R code on OSF: https://doi.org/10.17605/OSF.IO/2SZ48
- Key findings: The per-problem aspect-elevation rose gave the highest accuracy (0.75) and best ratings, across training levels. Separate graphics were slowest; one combined graphic was least accurate. Linking aspect and elevation per problem lowers cognitive load.
- Relevance to Colorado project: Use a per-problem aspect-elevation rose (CAIC/avalanche.org style) next to the leaflet map. OSF code is in R and reusable.

### Fisher et al. 2022. Travel and terrain advice statements
- Citation: Fisher, K. C., Haegeli, P., Mair, P. (2022). Travel and terrain advice statements in public avalanche bulletins: a quantitative analysis of who uses this information, what makes it useful, and how it can be improved for users. Natural Hazards and Earth System Sciences 22, 1973-2000.
- DOI: https://doi.org/10.5194/nhess-22-1973-2022
- PDF: `Fisher2022_TravelTerrainAdvice.pdf`
- Methods: Online survey (Canada, US); proportional-odds ordinal mixed-effects models on phrasing variants.
- Data: North American bulletin users.
- Key findings: Core audience is users with introductory training. Less jargon improved understanding for users with no or introductory training; adding a short explanation made advice more useful.
- Relevance to Colorado project: Write app tooltips and popups in plain language with a one-line "why".

## 4. Human factors and decision aids

### McCammon 2002. Evidence of heuristic traps in recreational avalanche accidents
- Citation: McCammon, I. (2002). Evidence of heuristic traps in recreational avalanche accidents. Proceedings ISSW 2002, Penticton, BC, 244-251.
- URL: https://arc.lib.montana.edu/snow-science/item/837
- PDF: `McCammon2002_HeuristicTraps.pdf`
- Methods: Exposure score per accident from obvious hazard clues; compares exposure when heuristic cues were present vs absent.
- Data: 598 US recreational avalanche accidents, from records maintained by the Colorado Avalanche Information Center.
- Key findings: Social proof, commitment and scarcity traps were significant; group size and training level changed susceptibility; avalanche training did not protect against several traps. (A 2020 critique, "Rethinking the heuristic traps paradigm in avalanche education", argues the concepts are loosely operationalized.)
- Relevance to Colorado project: Built on CAIC accident data, so the same records can feed exposure and risk models. Motivates showing simple "obvious clue" counts in the app.

### Haegeli et al. 2006. The Avaluator
- Citation: Haegeli, P., McCammon, I., Jamieson, B., Israelson, C., Statham, G. (2006). The Avaluator - a Canadian rule-based avalanche decision support tool for amateur recreationists. Proceedings ISSW 2006, Telluride, CO, 254-263.
- URL: https://arc.lib.montana.edu/snow-science/item/934
- PDF: `Haegeli2006_Avaluator.pdf`
- Methods: Rule-based design combining trip planner (danger rating x ATES terrain class) and an "obvious clues" checklist, calibrated on accident records.
- Data: Canadian and US accident data.
- Key findings: Pocket card that crosses forecast danger with terrain class to give "normal caution / extra caution / not recommended". Prevention values were later disputed (Uttl et al., ISSW 2009/2012); Avaluator 2.0 replaced obvious clues with slope evaluation.
- Relevance to Colorado project: The danger x terrain-class matrix is an easy, explainable overlay for leaflet (danger raster crossed with ATES or slope-angle class).

## 5. Recreational exposure from GPS tracks

### Miller et al. 2018. Uphill vs downhill terrain selection (Colorado)
- Citation: Miller, A. D., Squires, J. R., Olson, L. E., Roberts, E. K. (2018). Acceptable risk for backcountry skiers and riders from avalanche hazards: differences in uphill and downhill terrain selection. Proceedings ISSW 2018, Innsbruck, P19.3.
- URL: https://arc.lib.montana.edu/snow-science/objects/ISSW2018_P19.3.pdf
- PDF: `Miller2018_ColoradoGPSTerrain.pdf`
- Methods: GPS tracks split into uphill/downhill with an adapted Douglas-Peucker algorithm; compares slope, curvature, aspect, roughness, canopy, and forecast danger between segments.
- Data: 433,555 GPS points from 687 tracks, Colorado, 2011-2013.
- Key findings: Differences are small overall, but on the steepest slopes skiers pick steeper, more northeasterly and more convex terrain when descending. 70% of tracks entered the steepest 5% of slopes.
- Relevance to Colorado project: Only Colorado GPS exposure dataset found. Shows exposure should be modelled on descent segments, and gives a terrain-variable list (sf/terra-friendly).

### Sykes et al. 2020. GPS tracking and surveys of out-of-bounds skiers
- Citation: Sykes, J., Hendrikx, J., Johnson, J., Birkeland, K. W. (2020). Combining GPS tracking and survey data to better understand travel behavior of out-of-bounds skiers. Applied Geography 122, 102261.
- DOI: https://doi.org/10.1016/j.apgeog.2020.102261
- PDF: not downloaded. Published version is CC BY open access, but the publisher and repository (scholarworks.montana.edu/xmlui/handle/1/16536) were unreachable from this session; download manually.
- Methods: GPS tracks plus surveys; models of distance travelled from the ski area boundary before descending.
- Data: 136 out-of-bounds skiers at Bridger Bowl (Saddle Peak), Montana, 19 field days.
- Key findings: Women, people with formal avalanche education, and people who believed patrol mitigated hazard outside the boundary travelled farther before descending; that distance correlates with time in complex terrain.
- Relevance to Colorado project: Relevant to sidecountry terrain near Colorado resorts (e.g. Berthoud, Loveland, Vail Pass).

### Hendrikx et al. 2022. Tracking decision-making with GPS tracks and surveys
- Citation: Hendrikx, J., Johnson, J., Mannberg, A. (2022). Tracking decision-making of backcountry users using GPS tracks and participant surveys. Applied Geography 144, 102729.
- DOI: https://doi.org/10.1016/j.apgeog.2022.102729
- PDF: not downloaded. Open access (CC BY-NC-ND) but publisher and repositories unreachable from this session; download manually.
- Methods: Smartphone-app GPS tracks plus online surveys; exposure measured as time in ATES classes.
- Data: 770 tracks, ~1.3 million points, citizen-science volunteers (North America).
- Key findings: Self-identified experts had more education but also more exposure overall and more time in ATES class 3 (complex) terrain. Self-selected sample.
- Relevance to Colorado project: ATES-based exposure metric to replicate; shows that training does not reduce exposure.

### Schäfer et al. 2026. Predicting backcountry skiing activity from user-generated content
- Citation: Schäfer, L., Techel, F., Schmudlach, G., Purves, R. S. (2026). Tracking the slopes: a spatio-temporal prediction model for backcountry skiing activity in the Swiss Alps using user-generated content. Natural Hazards and Earth System Sciences 26, 1537-1559.
- DOI: https://doi.org/10.5194/nhess-26-1537-2026
- PDF: `Schafer2026_BackcountryActivityUGC.pdf`
- Methods: Random forests (R randomForest) predicting daily activity per warning region from weather, snow, danger level, calendar and access variables; leave-one-season-out CV.
- Data: >6,800 user-uploaded GPS tracks (2013-2024) and ~7.3 million route-page clicks (Skitourenguru).
- Key findings: Clicks lead tracks by about a day (rho 0.63). Weekends (+50% tracks) and sun (+60%) dominate; danger level effects are small. Click model R2 0.65.
- Relevance to Colorado project: Blueprint for a daily exposure model by CAIC zone. Strava heatmaps or similar could stand in for Skitourenguru; no peer-reviewed Strava-based avalanche exposure study was found.

## 6. Satellite avalanche detection

### Eckerstorfer et al. 2019. Near-real-time Sentinel-1 avalanche monitoring in Norway
- Citation: Eckerstorfer, M., Vickers, H., Malnes, E., Grahn, J. (2019). Near-real time automatic snow avalanche activity monitoring system using Sentinel-1 SAR data in Norway. Remote Sensing 11(23), 2863.
- DOI: https://doi.org/10.3390/rs11232863
- PDF: `Eckerstorfer2019_Sentinel1AutoDetectionNorway.pdf`
- Methods: Temporal change detection on VV and VH backscatter between repeat-orbit pairs, Difference-of-Gaussians filter, thresholding, masked to potential runout zones.
- Data: 5 years of Sentinel-1 over 150 x 100 km in northern Norway; field observations.
- Key findings: Polygons ~10 min after download. Mean POD 67% (max >85%), mean FAR 46%. 77% of field-observed avalanches were visible to manual interpretation; algorithm accuracy 79% vs manual, best for medium to large wet avalanches. Pre-operational at the Norwegian warning service.
- Relevance to Colorado project: Change detection on Sentinel-1 (via GEE or ASF HyP3) is feasible for a Colorado avalanche activity layer, with expected skill limited to larger events.

### Bianchi et al. 2021. SAR avalanche segmentation with FCNs
- Citation: Bianchi, F. M., Grahn, J., Eckerstorfer, M., Malnes, E., Vickers, H. (2021). Snow avalanche segmentation in SAR images with fully convolutional neural networks. IEEE JSTARS 14, 75-82.
- DOI: https://doi.org/10.1109/JSTARS.2020.3036914 ; arXiv: https://arxiv.org/abs/1910.05411
- PDF: `Bianchi2021_SARAvalancheSegmentationFCN.pdf` (arXiv v2)
- Methods: U-Net style FCN, 6 input channels (backscatter change plus terrain).
- Data: 6,345 manually labelled avalanches in 117 Sentinel-1 scenes (Norway).
- Key findings: F1 > 0.66 vs 0.38 for the earlier threshold detector; misses mostly small avalanches.
- Relevance to Colorado project: Architecture and input-stack design to reuse if labelled Colorado debris exists.

### Bianchi and Grahn 2025. Monitoring snow avalanches from SAR with deep learning
- Citation: Bianchi, F. M., Grahn, J. (2025). Monitoring snow avalanches from SAR data with deep learning. arXiv:2502.18157 (book chapter).
- DOI: https://doi.org/10.48550/arXiv.2502.18157
- PDF: `BianchiGrahn2025_SARDeepLearningMonitoring.pdf`
- Methods: Review from classification to segmentation; benchmarks newer segmentation networks.
- Data: >4,500 annotated Sentinel-1 images; multi-winter mapping of Norway.
- Key findings: Modern segmentation models beat traditional methods; country-scale multi-year inventories reveal spatial/temporal patterns.
- Relevance to Colorado project: Good current entry point to the SAR deep learning literature.

### Bühler et al. 2019. Rapid SPOT6 mapping of an extreme avalanche period
- Citation: Bühler, Y., Hafner, E. D., Zweifel, B., Zesiger, M., Heisig, H. (2019). Where are the avalanches? Rapid SPOT6 satellite data acquisition to map an extreme avalanche period over the Swiss Alps. The Cryosphere 13, 3225-3238.
- DOI: https://doi.org/10.5194/tc-13-3225-2019
- PDF: `Buhler2019_SPOT6AvalancheMapping.pdf`
- Methods: Tasked 1.5 m SPOT6, orthorectified with swissALTI3D; manual mapping; helicopter-photo validation.
- Data: 12,500 km²; 18,737 outlines (EnviDat: https://doi.org/10.16904/envidat.77).
- Key findings: 73% accuracy (80% sunlit, 64% shaded). ~600 h mapping, ~EUR 80,000 imagery.
- Relevance to Colorado project: Shows what a full event inventory costs; a model for documenting a Colorado cycle (e.g. March 2019) with commercial or Planet imagery.

### Hafner et al. 2021. Mapping avalanches with satellites: performance and completeness
- Citation: Hafner, E. D., Techel, F., Leinss, S., Bühler, Y. (2021). Mapping avalanches with satellites - evaluation of performance and completeness. The Cryosphere 15, 983-1004.
- DOI: https://doi.org/10.5194/tc-15-983-2021
- PDF: `Hafner2021_MappingAvalanchesSatellites.pdf`
- Methods: Expert manual mapping from SPOT6, Sentinel-2 and Sentinel-1 compared to ground/helicopter photo truth.
- Data: ~180 km² around Davos, events in Jan 2018 and Jan 2019; 298 avalanches size 2-5.
- Key findings: POD/PPV: SPOT6 0.74/0.88, Sentinel-1 0.27/0.87, Sentinel-2 0.06/0.81. Sentinel-1 catches ~90% of size 4 and all size 5. SPOT POD drops to 0.15 in cast shadow. Incomplete ground truth inflates POD.
- Relevance to Colorado project: Sets realistic expectations: free Sentinel-1 gives large-event activity only; Sentinel-2 is not useful for individual avalanches.

### Hafner et al. 2022. Deep learning avalanche mapping from SPOT 6/7
- Citation: Hafner, E. D., Barton, P., Daudt, R. C., Wegner, J. D., Schindler, K., Bühler, Y. (2022). Automated avalanche mapping from SPOT 6/7 satellite imagery with deep learning: results, evaluation, potential and limitations. The Cryosphere 16, 3517-3530.
- DOI: https://doi.org/10.5194/tc-16-3517-2022
- PDF: `Hafner2022_DeepLearningSPOTAvalanches.pdf`
- Methods: Modified DeepLabV3+ segmentation; geographically separated train/validation/test regions.
- Data: 24,778 manually mapped polygons (SPOT 6/7, Jan 2018 and Jan 2019).
- Key findings: POD 0.61, PPV 0.67, F1 0.63, similar to agreement between human experts. Code: https://github.com/aval-e/DeepLab4Avalanches (Zenodo https://doi.org/10.5281/zenodo.7014498).
- Relevance to Colorado project: Open code; pretrained approach could be tested on Colorado optical imagery.

### Keskinen et al. 2022. Sentinel-1 detection in a transitional snow climate (US)
- Citation: Keskinen, Z., Hendrikx, J., Eckerstorfer, M., Birkeland, K. (2022). Satellite detection of snow avalanches using Sentinel-1 in a transitional snow climate. Cold Regions Science and Technology 199, 103558.
- DOI: https://doi.org/10.1016/j.coldregions.2022.103558
- PDF: not downloaded. Green OA copies exist (Zenodo https://doi.org/10.5281/zenodo.7397475, UiT Munin hdl 10037/27584) but both blocked automated download; download manually.
- Methods: Expert manual interpretation of Sentinel-1 change images validated against field avalanche records.
- Data: Four avalanche cycles in Wyoming and Utah; 258 field-reported dry slab avalanches.
- Key findings: POD 65% for size D3 and larger. Detection improves with longer paths, larger size, steeper slopes and shorter time between event and satellite pass.
- Relevance to Colorado project: Closest climate analog to Colorado (US intermountain/continental). Use its controlling factors to set expectations and filter detections.

### Eckerstorfer et al. 2016. Remote sensing of snow avalanches: review
- Citation: Eckerstorfer, M., Bühler, Y., Frauenfelder, R., Malnes, E. (2016). Remote sensing of snow avalanches: recent advances, potential, and limitations. Cold Regions Science and Technology 121, 126-140.
- DOI: https://doi.org/10.1016/j.coldregions.2015.11.001
- PDF: not downloaded. Green OA copy in NGI Brage (hdl 11250/3087436) but unreachable from this session.
- Methods/data: Review of ground, airborne and spaceborne optical, lidar and radar avalanche detection.
- Key findings: Remote sensing gives objective, safe, spatially continuous observations; small and dry avalanches remain hard.
- Relevance to Colorado project: Background chapter for the remote sensing section.

---

## Methods & tools worth adopting

Risk framing
- Separate layers: hazard (danger rating / CMAH problem by aspect-elevation), exposure (GPS-derived use or terrain class), vulnerability/consequence (terrain traps, size). Do not label a danger map as "risk".
- Relative risk multipliers from Winkler et al. 2021: ~4x per danger level step from Low to Considerable, ~6x inside the forecast aspect-elevation core zone. Easy to compute with terra: danger raster x core-zone mask x slope/ATES class.
- Road corridors: AHI / PDI with waiting traffic (Hendrikx and Owens 2008; Hamre et al. 2023) using CDOT traffic counts and path frequencies.
- Exposure modelling: random forest on calendar, weather and danger (Schäfer et al. 2026), split tracks into up/down segments (Miller et al. 2018).

Visualization lessons for a Shiny/leaflet app
- Per-problem aspect-elevation rose beside the map (Fisher et al. 2021). One rose per problem beats one combined graphic.
- Show non-linearity: users read 1-5 as linear (Morgan et al. 2023). Options: legend that shows relative risk multipliers, or bar widths scaled to risk, not equal steps.
- Use the official North American danger colors and icons for consistency; pair color with the level number and text for color-blind users.
- Plain-language popups with a one-line explanation (Fisher et al. 2022). Avoid jargon such as "persistent slab" without a definition tooltip.
- Layered detail: simple go/caution view for novices, expandable technical detail for experts (Engeset et al. 2018; Statham et al. 2010).
- Danger x terrain matrix (Avaluator idea): cross danger with slope-angle or ATES class for a simple "extra caution" overlay.
- User-test with a small comprehension task scored against forecaster intent (Engeset's comprehension effectiveness score).
- R code for mixed-effects analysis of user tests is on OSF (Fisher et al. 2021).

Open SAR / satellite detection code and data
- DeepLab4Avalanches (SPOT 6/7, PyTorch): https://github.com/aval-e/DeepLab4Avalanches
- Sentinel-1 change-detection recipe (Eckerstorfer et al. 2019): VV/VH ratio of post/pre images from the same orbit, DoG filter, threshold, runout mask. Can be implemented in Google Earth Engine (rgee) or with terra on ASF RTC products. No official open-source release of the Norwegian pipeline was found.
- Swiss SPOT avalanche outlines on EnviDat (https://doi.org/10.16904/envidat.77) for training/validation.

## Open gaps

- No peer-reviewed study found using Strava (or similar) heatmaps to estimate avalanche exposure; Colorado GPS exposure data limited to Miller et al. 2018 (2011-2013).
- No Colorado-specific quantitative backcountry risk estimate (accidents / exposure by danger level) like Winkler et al. 2021.
- Sentinel-1 detection skill is unvalidated in Colorado's continental snowpack, where dry slabs on persistent layers dominate; Keskinen et al. 2022 (WY, UT) is the closest analog.
- Little empirical work on visualizing forecast uncertainty on maps in North America; most user studies test bulletin graphics, not interactive maps.
- Road risk (AHI) for Colorado corridors appears to be in older CDOT reports; no recent public update found.
