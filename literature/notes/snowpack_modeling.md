# Physical snowpack modeling and snow stability

PDFs: `literature/papers/snowpack_modeling/`

## Overview

Physical snowpack models simulate the layered snow cover from weather inputs. They track grain type, density, temperature, hardness and liquid water by layer. Two models dominate avalanche work: SNOWPACK (SLF, Switzerland) and Crocus (Meteo-France, inside SURFEX). Both can run at points (weather stations) or on grids, driven by numerical weather prediction (NWP) or gridded reanalyses. iSnobal, wrapped by AWSM, is a distributed energy-balance model built for water supply (SWE, melt). It has no grain types or stability output, but it handles basin-scale mass and energy well and can assimilate lidar snow depth. Stability is derived from simulated layers using indices: the skier stability index (SK38), the natural stability index, structural instability (RTA, "lemons"), critical crack length (rc), and newer machine-learning classifiers trained on observed profiles (Mayer et al. 2022 random forest, P_unstable).

Since about 2010 the field has moved from single-site validation to regional, NWP-driven grids. Main findings: precipitation and snow depth errors are the largest source of error. In shallow continental snowpacks, depth errors change faceting and depth hoar growth. Models are good at detecting persistent weak layers, especially surface hoar, but produce many false alarms for facets and crusts. Operational use is growing in Switzerland, France, Canada (Avalanche Canada, HRDPS + SNOWPACK) and Colorado (CAIC, in-house WRF 2 km + SNOWPACK since 2022-23). Profile alignment, averaging and clustering (Herla et al., with open R packages) make large simulated datasets usable by forecasters. No published study yet evaluates gridded SNOWPACK skill for Colorado persistent weak layers. This is a clear gap.

---

## Papers

### 1. Bartelt and Lehning 2002: SNOWPACK Part I (classic)
- **Citation:** Bartelt, P., Lehning, M. (2002). A physical SNOWPACK model for the Swiss avalanche warning: Part I: numerical model. *Cold Regions Science and Technology*, 35(3), 123-145.
- **DOI:** https://doi.org/10.1016/S0165-232X(02)00074-5
- **PDF:** not downloaded (paywalled)
- **Methods:** 1D Lagrangian finite element model for heat transfer, settling (viscous creep), phase change and water transport in a layered snowpack.
- **Data:** Swiss IMIS automatic station network.
- **Key findings:** Defines the model core that all later SNOWPACK stability work builds on.
- **Relevance to Colorado project:** The base reference for any SNOWPACK run, including CAIC's operational setup.

### 2. Lehning et al. 2002: SNOWPACK Parts II and III (classic)
- **Citation:** Lehning, M., Bartelt, P., Brown, B., Fierz, C., Satyawali, P. (2002). A physical SNOWPACK model for the Swiss avalanche warning: Part II. Snow microstructure. *CRST*, 35(3), 147-167. Lehning, M., Bartelt, P., Brown, B., Fierz, C. (2002). Part III: meteorological forcing, thin layer formation and evaluation. *CRST*, 35(3), 169-184.
- **DOI:** https://doi.org/10.1016/S0165-232X(02)00073-3 ; https://doi.org/10.1016/S0165-232X(02)00072-1
- **PDF:** not downloaded (paywalled)
- **Methods:** Part II covers microstructure parameters (grain size, bond size, sphericity, dendricity) and grain-type classification. Part III covers forcing, surface hoar and crust formation, and evaluation against profiles.
- **Data:** Swiss IMIS stations and manual profiles.
- **Key findings:** Thin critical layers (surface hoar, crusts) can be simulated from station forcing. Results are sensitive to radiation and turbulent flux inputs.
- **Relevance to Colorado project:** Explains how SNOWPACK produces depth hoar and facets. This is the core process for Colorado's continental snowpack.

### 3. Vionnet et al. 2012: Crocus in SURFEX
- **Citation:** Vionnet, V., Brun, E., Morin, S., Boone, A., Faroux, S., Le Moigne, P., Martin, E., Willemet, J.-M. (2012). The detailed snowpack scheme Crocus and its implementation in SURFEX v7.2. *Geoscientific Model Development*, 5, 773-791.
- **DOI:** https://doi.org/10.5194/gmd-5-773-2012
- **PDF:** `Vionnet2012_CrocusSURFEX.pdf`
- **Methods:** Describes Crocus physics and its coupling to the ISBA land surface scheme inside SURFEX. Supports standalone 1D, distributed and coupled runs.
- **Data:** Col de Porte site; distributed run over the Grandes Rousses massif; Dome C, Antarctica.
- **Key findings:** Crocus has been operational for French avalanche forecasting for about 20 years. SURFEX lets it run over whole mountain ranges, from point to fully coupled atmosphere.
- **Relevance to Colorado project:** Crocus is the main open alternative to SNOWPACK for a gridded Colorado run. The standard reference.

### 4. Marks et al. 1999: iSnobal (classic)
- **Citation:** Marks, D., Domingo, J., Susong, D., Link, T., Garen, D. (1999). A spatially distributed energy balance snowmelt model for application in mountain basins. *Hydrological Processes*, 13(12-13), 1935-1959.
- **DOI:** https://doi.org/10.1002/(SICI)1099-1085(199909)13:12/13<1935::AID-HYP868>3.0.CO;2-C
- **PDF:** not downloaded (paywalled)
- **Methods:** Two-layer gridded energy and mass balance snow model (iSnobal), built from the point model Snobal.
- **Data:** Mountain basins in Idaho (Reynolds Creek area).
- **Key findings:** Distributed energy balance gives realistic snow cover development and melt in complex terrain.
- **Relevance to Colorado project:** Base model for AWSM. Good for SWE and depth grids, but it has no stratigraphy, so no weak layer output.

### 5. Havens et al. 2020: AWSM
- **Citation:** Havens, S., Marks, D., Sandusky, M., Hedrick, A., Johnson, M., Robertson, M., Trujillo, E. (2020). Automated Water Supply Model (AWSM): Streamlining and standardizing application of a physically based snow model for water resources and reproducible science. *Computers & Geosciences*, 144, 104571.
- **DOI:** https://doi.org/10.1016/j.cageo.2020.104571
- **PDF:** not downloaded (accepted manuscript listed as OA on ScienceDirect, but the automated download was blocked; open via DOI in a browser)
- **Methods:** Python framework that chains SMRF (forcing distribution from stations or NWP) and iSnobal (energy balance), plus pre- and post-processing, all in Docker.
- **Data:** Western US basins (USDA-ARS operational water supply runs).
- **Key findings:** Standard, reproducible workflow for running iSnobal operationally across many basins.
- **Relevance to Colorado project:** Open code (github.com/USDA-ARS-NWRC/awsm) for gridded SWE and depth over Colorado. Could supply snow depth to check or correct a SNOWPACK run.

### 6. Hedrick et al. 2018: ASO lidar insertion into iSnobal
- **Citation:** Hedrick, A. R., Marks, D., Havens, S., Robertson, M., Johnson, M., Sandusky, M., Marshall, H.-P., Kormos, P. R., Bormann, K. J., Painter, T. H. (2018). Direct insertion of NASA Airborne Snow Observatory-derived snow depth time series into the iSnobal energy balance snow model. *Water Resources Research*, 54(10), 8045-8063.
- **DOI:** https://doi.org/10.1029/2018WR023190
- **PDF:** not downloaded (OA at AGU/Wiley, but the automated download was blocked; open via DOI)
- **Methods:** Repeat ASO lidar snow depth maps inserted directly into iSnobal model state during the season.
- **Data:** Tuolumne River basin, Sierra Nevada; ASO flights.
- **Key findings:** Updating depth with lidar removes accumulated precipitation error and improves distributed SWE.
- **Relevance to Colorado project:** ASO flies Colorado basins. This approach is the same idea CAIC uses with NOHRSC depth: fix snow depth, then let physics handle the rest.

### 7. Bellaire, Jamieson and Fierz 2011: SNOWPACK forced by NWP
- **Citation:** Bellaire, S., Jamieson, J. B., Fierz, C. (2011). Forcing the snow-cover model SNOWPACK with forecasted weather data. *The Cryosphere*, 5, 1115-1125.
- **DOI:** https://doi.org/10.5194/tc-5-1115-2011
- **PDF:** `Bellaire2011_ForcingSNOWPACKNWP.pdf`
- **Methods:** Coupled SNOWPACK to the Canadian GEM15 NWP model. Filtered forecast precipitation before use as model input.
- **Data:** Mt. Fidelity, BC, five winters (2005-2010); station and manual profile data.
- **Key findings:** Raw NWP precipitation was overestimated. After filtering, snow depth and new snow were well simulated, and over half of the relevant surface hoar and crust layers were reproduced.
- **Relevance to Colorado project:** The first proof that an NWP + SNOWPACK chain works in data-sparse regions. Shows precipitation bias correction is required.

### 8. Bellaire and Jamieson 2013: forecasting critical layer formation
- **Citation:** Bellaire, S., Jamieson, B. (2013). Forecasting the formation of critical snow layers using a coupled snow cover and weather model. *Cold Regions Science and Technology*, 94, 37-44.
- **DOI:** https://doi.org/10.1016/j.coldregions.2013.06.007
- **PDF:** not downloaded (paywalled)
- **Methods:** GEM15 + SNOWPACK chain used to forecast the formation of surface hoar and crusts.
- **Data:** Western Canada study sites and field observations.
- **Key findings:** The coupled chain can forecast the formation of some critical layers, mainly surface hoar.
- **Relevance to Colorado project:** Supports using HRRR forecasts to flag new weak layer formation before burial.

### 9. Queno et al. 2016: Crocus driven by 2.5 km AROME over the Pyrenees
- **Citation:** Quéno, L., Vionnet, V., Dombrowski-Etchevers, I., Lafaysse, M., Dumont, M., Karbou, F. (2016). Snowpack modelling in the Pyrenees driven by kilometric-resolution meteorological forecasts. *The Cryosphere*, 10, 1571-1589.
- **DOI:** https://doi.org/10.5194/tc-10-1571-2016
- **PDF:** `Queno2016_PyreneesNWPSnowpack.pdf`
- **Methods:** Gridded Crocus driven by AROME NWP (2.5 km), compared with the SAFRAN-driven run. Four winters (2010-2014).
- **Data:** Snow depth and SWE stations, precipitation gauges, MODIS snow cover.
- **Key findings:** AROME captures mesoscale orographic snow patterns that SAFRAN misses, but has a positive depth bias. Both runs miss big accumulation and depletion events (wind erosion and settling are not modeled).
- **Relevance to Colorado project:** Closest analogue to an HRRR (3 km) + snowpack grid over Colorado. Expect precipitation bias and missing wind redistribution.

### 10. Vernay et al. 2022: S2M reanalysis
- **Citation:** Vernay, M., Lafaysse, M., Monteiro, D., Hagenmuller, P., Nheili, R., Samacoïts, R., Verfaillie, D., Morin, S. (2022). The S2M meteorological and snow cover reanalysis over the French mountainous areas: description and evaluation (1958-2021). *Earth System Science Data*, 14, 1707-1733.
- **DOI:** https://doi.org/10.5194/essd-14-1707-2022
- **PDF:** `Vernay2022_S2MReanalysis.pdf`
- **Methods:** SAFRAN meteorological analysis drives SURFEX/ISBA-Crocus and MEPRA (avalanche hazard diagnosis), run by massif, elevation, slope and aspect rather than by grid cell.
- **Data:** ERA-40 and ARPEGE plus in situ observations; evaluated against 665 snow depth stations.
- **Key findings:** A 60+ year open reanalysis of snow and avalanche-relevant variables. Documents trends and known limits.
- **Relevance to Colorado project:** A template for a Colorado "zone x elevation band x aspect" reanalysis, which fits CAIC's polygon and elevation band structure.

### 11. Morin et al. 2020: snowpack models in operational forecasting (review)
- **Citation:** Morin, S., Horton, S., Techel, F., Bavay, M., Coléou, C., Fierz, C., Gobiet, A., Hagenmuller, P., Lafaysse, M., Ližar, M., Mitterer, C., Monti, F., Müller, K., Olefs, M., Snook, J. S., van Herwijnen, A., Vionnet, V. (2020). Application of physical snowpack models in support of operational avalanche hazard forecasting: A status report on current implementations and prospects for the future. *Cold Regions Science and Technology*, 170, 102910.
- **DOI:** https://doi.org/10.1016/j.coldregions.2019.102910
- **PDF:** journal version not downloaded (publisher OA copy blocked automated download). Precursor ISSW 2018 paper with the same title and scope downloaded: `Morin2018_OperationalSnowpackModels_ISSW.pdf`
- **Methods:** Review of operational SNOWPACK and Crocus setups across services (France, Switzerland, Austria, Canada, Colorado, Slovenia, Norway).
- **Data:** Survey of implementations.
- **Key findings:** There is a gap between model capability and forecaster use. Barriers: forcing errors, lack of validation, poor visualization, lack of trust. Lists priority research needs.
- **Relevance to Colorado project:** Includes CAIC (Snook). Best single starting reference for the operational landscape.

### 12. Snook, Cooperstein and Greene 2023: CAIC snowpack modeling
- **Citation:** Snook, J., Cooperstein, M., Greene, E. (2023). Snowpack modeling efforts at the Colorado Avalanche Information Center. *Proceedings, International Snow Science Workshop*, Bend, Oregon, 115-119.
- **URL:** https://arc.lib.montana.edu/snow-science/item/2862
- **PDF:** `../colorado_climate/Snook2023_CAICSnowpackModeling.pdf`
- **Methods:** In-house WRF (6 and 2 km nests, 4 runs per day) drives SNOWPACK, using 6-12 h forecasts stitched into a continuous series. Snow depth is replaced with the NOHRSC daily gridded snowfall/depth analysis, interpolated to grid points. Runs every 2 km point above 2800 m in 103 forecast polygons (11,430 points x 5 aspects at 38 degrees, about 57,000 profiles per day). Averaging uses dynamic time warping barycenter averaging (SFU R package) by polygon, elevation band (BTL 2800-3200 m, NTL 3200-3500 m, ATL >3500 m) and aspect.
- **Data:** 2022-23 season, Colorado; comparisons with field profiles ongoing.
- **Key findings:** WRF-only runs overpredicted snow depth, which reduced depth hoar and made the snowpack look too stable. Constraining depth with NOHRSC improved depth hoar representation. North aspects show basal depth hoar; south aspects show melt-freeze crusts.
- **Relevance to Colorado project:** The direct Colorado precedent. Its polygons, elevation bands and aspect setup should be matched or reused.

### 13. Palomaki and Miller 2023: AWS vs HRRR forcing for SNOWPACK
- **Citation:** Palomaki, R. T., Miller, Z. S. (2023). Assessing snowpack stratigraphy accuracy based on different input data: insights for operational avalanche forecasting. *Proceedings, International Snow Science Workshop*, Bend, Oregon (paper P1.26).
- **URL:** https://arc.lib.montana.edu/snow-science/objects/ISSW2023_P1.26.pdf
- **PDF:** `Palomaki2023_SNOWPACKInputHRRRvsAWS.pdf`
- **Methods:** SNOWPACK at one site driven by (a) an on-site AWS and (b) HRRR output. Profiles compared with 10 manual profiles using dynamic time warping similarity. Includes a cost-benefit analysis.
- **Data:** Bridger Range, southwest Montana, one season.
- **Key findings:** AWS forcing gave better similarity than HRRR, especially for new snow and bulk grain types. HRRR shortwave radiation poorly represents terrain. Both runs created extra melt-freeze crusts. Bias correction of temperature and precipitation was needed. Estimated cost: about $4,000 personnel to start, plus about $22,000 for an AWS.
- **Relevance to Colorado project:** The only US HRRR + SNOWPACK stratigraphy test found. Expect a radiation and precipitation bias correction step if you use HRRR.

### 14. Horton and Haegeli 2022: snow depth checks on regional simulations
- **Citation:** Horton, S., Haegeli, P. (2022). Using snow depth observations to provide insight into the quality of snowpack simulations for regional-scale avalanche forecasting. *The Cryosphere*, 16, 3393-3411.
- **DOI:** https://doi.org/10.5194/tc-16-3393-2022
- **PDF:** `Horton2022_SnowDepthValidation.pdf`
- **Methods:** HRDPS (2.5 km) + SNOWPACK at treeline grid points, compared with upscaled AWS and manual snow depth. Observation quality checked against storm-period hazard ratings.
- **Data:** 21 forecast regions, western Canada, 2020-21.
- **Key findings:** Coast Mountains were overpredicted and interior Rockies underpredicted. Depth errors mattered most in the interior, where faceting is sensitive to depth. In some regions the model may be more reliable than the sparse observations.
- **Relevance to Colorado project:** The Canadian Rockies are the closest snow climate analogue to Colorado. Use SNOTEL and CoCoRaHS-type depth data the same way to judge the grid.

### 15. Herla et al. 2021: snow profile alignment and similarity
- **Citation:** Herla, F., Horton, S., Mair, P., Haegeli, P. (2021). Snow profile alignment and similarity assessment for aggregating, clustering, and evaluating snowpack model output for avalanche forecasting. *Geoscientific Model Development*, 14, 239-258.
- **DOI:** https://doi.org/10.5194/gmd-14-239-2021
- **PDF:** `Herla2021_SnowProfileAlignment.pdf`
- **Methods:** Dynamic time warping aligns layers between profiles (grain type, hardness, age). A hazard-focused similarity score supports clustering.
- **Data:** Simulated and observed profiles from western Canada.
- **Key findings:** Gives a quantitative way to compare model vs observed profiles and to group grid points by similar conditions.
- **Relevance to Colorado project:** Implemented in R (`sarp.snowprofile`, `sarp.snowprofile.alignment` on CRAN). Fits your stack directly.

### 16. Herla, Haegeli and Mair 2022: profile averaging tool
- **Citation:** Herla, F., Haegeli, P., Mair, P. (2022). A data exploration tool for averaging and accessing large data sets of snow stratigraphy profiles useful for avalanche forecasting. *The Cryosphere*, 16, 3149-3162.
- **DOI:** https://doi.org/10.5194/tc-16-3149-2022
- **PDF:** `Herla2022_ProfileDataExploration.pdf`
- **Methods:** DTW barycenter averaging creates a representative profile from many simulated profiles, with layer distribution statistics.
- **Data:** Distributed SNOWPACK simulations, western Canada.
- **Key findings:** Large grids of profiles can be summarized into region-level "average" profiles that look like forecaster summary profiles.
- **Relevance to Colorado project:** This is the method CAIC now tests for its polygons. Directly usable for Shiny visualizations of zone-average stratigraphy.

### 17. Herla et al. 2024: large-scale validation of critical layers
- **Citation:** Herla, F., Haegeli, P., Horton, S., Mair, P. (2024). A large-scale validation of snowpack simulations in support of avalanche forecasting focusing on critical layers. *Natural Hazards and Earth System Sciences*, 24, 2727-2756.
- **DOI:** https://doi.org/10.5194/nhess-24-2727-2024
- **PDF:** `Herla2024_CriticalLayerValidation.pdf`
- **Methods:** HRDPS + SNOWPACK v3.4 at 1004 grid points, 3 regions, alpine/treeline/below treeline. Unstable layers flagged by random forest P_unstable or by a process-based combination (RTA, SK38, rc). Compared with 167 forecaster-tracked layers of concern.
- **Data:** Whistler (maritime), Glacier NP (transitional), Banff-Yoho-Kootenay (continental); 10 winters (2014-2022).
- **Key findings:** Detection up to about 75% at about 40% precision. Facets were detected well (up to 90%) but caused most false alarms. Surface hoar precision was 80-100%. Crusts were poorly simulated. Day-to-day agreement with forecasters was weak. Not reliable enough to replace human assessment.
- **Relevance to Colorado project:** Gives a validation design and benchmark numbers. The continental BYK results are the best proxy for Colorado. Expect weak precision on facets.

### 18. Herla et al. 2025: quantitative avalanche problem module
- **Citation:** Herla, F., Haegeli, P., Horton, S., Mair, P. (2025). A quantitative module of avalanche hazard: comparing forecaster assessments of storm and persistent slab avalanche problems with information derived from distributed snowpack simulations. *Natural Hazards and Earth System Sciences*, 25, 625-646.
- **DOI:** https://doi.org/10.5194/nhess-25-625-2025
- **PDF:** `Herla2025_QuantitativeHazardModule.pdf`
- **Methods:** Groups simulated layers by regional burial date to track them in space and time. Derives distributions of avalanche problem characteristics (likelihood, size) from the grid.
- **Data:** Glacier National Park, Canada, 10 winters; forecaster hazard assessments.
- **Key findings:** Seasonal statistics agree well, daily assessments less so. Best agreement on storm slab presence and persistent slab likelihood and size. Model output may help decide when to drop a persistent slab problem. Danger ratings were better explained by percentiles of simulated instability than by single values.
- **Relevance to Colorado project:** A ready framework for turning gridded SNOWPACK into a risk map layer (e.g., percent of grid points with an unstable persistent layer per zone).

### 19. Schweizer et al. 2006: evaluating SNOWPACK stability predictions
- **Citation:** Schweizer, J., Bellaire, S., Fierz, C., Lehning, M., Pielmeier, C. (2006). Evaluating and improving the stability predictions of the snow cover model SNOWPACK. *Cold Regions Science and Technology*, 46(1), 52-59.
- **DOI:** https://doi.org/10.1016/j.coldregions.2006.05.007
- **PDF:** not downloaded (paywalled)
- **Methods:** Compared SNOWPACK stability indices with observed stability (rutschblock) and refined them using structural instability ideas.
- **Data:** Swiss manual profiles and stability tests.
- **Key findings:** The original indices discriminated poorly. Adding weak layer and interface properties improved classification.
- **Relevance to Colorado project:** Background for why simple SK38 alone is not enough.

### 20. Reuter, Schweizer and van Herwijnen 2015: point snow instability
- **Citation:** Reuter, B., Schweizer, J., van Herwijnen, A. (2015). A process-based approach to estimate point snow instability. *The Cryosphere*, 9, 837-847.
- **DOI:** https://doi.org/10.5194/tc-9-837-2015
- **PDF:** `Reuter2015_PointSnowInstability.pdf`
- **Methods:** Stress-based failure initiation criterion plus critical cut length for crack propagation, with inputs from snow micropenetrometer (SMP) measurements.
- **Data:** SMP and field test data, Swiss Alps.
- **Key findings:** Slopes are only prone to avalanches when both failure initiation and crack propagation criteria are met. This two-part concept was later built into SNOWPACK.
- **Relevance to Colorado project:** The theory behind combining SK38-type and rc indices in a stability layer.

### 21. Monti et al. 2016: skier stress in a layered snowpack
- **Citation:** Monti, F., Gaume, J., van Herwijnen, A., Schweizer, J. (2016). Snow instability evaluation: calculating the skier-induced stress in a multi-layered snowpack. *Natural Hazards and Earth System Sciences*, 16, 775-788.
- **DOI:** https://doi.org/10.5194/nhess-16-775-2016
- **PDF:** `Monti2016_SkierStressMultilayer.pdf`
- **Methods:** Simplified multi-layer elasticity replaces the half-space assumption when computing skier stress at the weak layer depth. Tested against finite element runs and observed profiles, then implemented in SNOWPACK.
- **Data:** Idealized profiles, manual profiles with stability tests, SNOWPACK simulations.
- **Key findings:** The refined skier stability index improved stability class accuracy over the classic SK38.
- **Relevance to Colorado project:** Stiff slabs over weak facets are common in Colorado; the layered approach matters there.

### 22. Gaume et al. 2017: critical crack length model
- **Citation:** Gaume, J., van Herwijnen, A., Chambon, G., Wever, N., Schweizer, J. (2017). Snow fracture in relation to slab avalanche release: critical state for the onset of crack propagation. *The Cryosphere*, 11, 217-228.
- **DOI:** https://doi.org/10.5194/tc-11-217-2017
- **PDF:** `Gaume2017_CrackPropagationOnset.pdf`
- **Methods:** Discrete element simulations lead to a new analytical critical crack length formula that includes slab elasticity and weak layer collapse.
- **Data:** Numerical experiments and propagation saw test (PST) field data.
- **Key findings:** Explains remote triggering from low-angle terrain and the decrease of critical length with slope angle. Easy to implement in SNOWPACK.
- **Relevance to Colorado project:** rc is the main propagation index for persistent slab problems, which dominate Colorado fatalities.

### 23. Richter et al. 2019: validating modeled critical crack length
- **Citation:** Richter, B., Schweizer, J., Rotach, M. W., van Herwijnen, A. (2019). Validating modeled critical crack length for crack propagation in the snow cover model SNOWPACK. *The Cryosphere*, 13, 3353-3366.
- **DOI:** https://doi.org/10.5194/tc-13-3353-2019
- **PDF:** `Richter2019_CriticalCrackLength.pdf`
- **Methods:** 157 PSTs on seven weak layers over 3 years near two AWS, compared with SNOWPACK rc. Reparameterized using weak layer density and grain size.
- **Data:** Davos, Switzerland field tests.
- **Key findings:** Normalized RMSE dropped from 1.80 to 0.28. Minima in modeled rc now line up better with observed weak layers.
- **Relevance to Colorado project:** Use the updated rc in any SNOWPACK run. CAIC/CSU field PST data could test it in Colorado.

### 24. Mayer et al. 2022: random forest instability model
- **Citation:** Mayer, S., van Herwijnen, A., Techel, F., Schweizer, J. (2022). A random forest model to assess snow instability from simulated snow stratigraphy. *The Cryosphere*, 16, 4593-4615.
- **DOI:** https://doi.org/10.5194/tc-16-4593-2022
- **PDF:** `../forecasting_ml/Mayer2022_InstabilityRF.pdf`
- **Methods:** Random forest trained on 742 manually matched observed vs simulated profiles. Six features of the weak layer and slab give P_unstable.
- **Data:** Swiss Alps profiles with rutschblock results; Davos avalanche activity over five winters.
- **Key findings:** Validation accuracy 88-93%, precision 96%. Classified 69% of avalanche days and 75% of non-avalanche days correctly. Now built into SNOWPACK output.
- **Relevance to Colorado project:** The current best single instability index from simulations. Its transfer to continental Colorado conditions is untested.

### 25. Mayer et al. 2023: natural avalanche prediction
- **Citation:** Mayer, S., Techel, F., Schweizer, J., van Herwijnen, A. (2023). Prediction of natural dry-snow avalanche activity using physics-based snowpack simulations. *Natural Hazards and Earth System Sciences*, 23, 3445-3465.
- **DOI:** https://doi.org/10.5194/nhess-23-3445-2023
- **PDF:** `../forecasting_ml/Mayer2023_NaturalAvalancheActivity.pdf`
- **Methods:** Avalanche-day predictor built from the RF instability model on virtual slopes around AWS. Also estimates avalanche size.
- **Data:** Swiss AWS-driven SNOWPACK runs and avalanche observations; 21-year danger level reanalysis.
- **Key findings:** The stratigraphy-based predictor beat a 3-day new snow benchmark (F1 0.71 vs 0.65); the average of both scored best (0.75). Deepest weak layer depth was the best indicator of maximum avalanche size.
- **Relevance to Colorado project:** A method to test against CAIC avalanche observations. Size from weak layer depth is useful for deep persistent slab risk mapping.

### 26. Reuter et al. 2022: avalanche problem types from simulations
- **Citation:** Reuter, B., Viallon-Galinier, L., Horton, S., van Herwijnen, A., Mayer, S., Hagenmuller, P., Morin, S. (2022). Characterizing snow instability with avalanche problem types derived from snow cover simulations. *Cold Regions Science and Technology*, 194, 103462.
- **DOI:** https://doi.org/10.1016/j.coldregions.2021.103462
- **PDF:** `Reuter2022_AvalancheProblemTypes.pdf` (OA copy from WSL DORA repository)
- **Methods:** Detects, tracks and assesses weak layers in SNOWPACK and Crocus output and assigns problem types (new snow, wind slab, persistent weak layer, wet snow).
- **Data:** Weissfluhjoch (16 years, seismic avalanche detection) and two western Canada sites.
- **Key findings:** Both models gave similar problem frequencies that matched observations reasonably well.
- **Relevance to Colorado project:** Maps model output to the same avalanche problem vocabulary CAIC uses.

### 27. Viallon-Galinier, Hagenmuller and Eckert 2023: stability + machine learning
- **Citation:** Viallon-Galinier, L., Hagenmuller, P., Eckert, N. (2023). Combining modelled snowpack stability with machine learning to predict avalanche activity. *The Cryosphere*, 17, 2245-2260.
- **DOI:** https://doi.org/10.5194/tc-17-2245-2023
- **PDF:** `../forecasting_ml/ViallonGalinier2023_StabilityRF.pdf`
- **Methods:** Random forest on S2M/Crocus snow, meteorological and mechanical stability indices (plus their time derivatives), with leave-one-out evaluation.
- **Data:** Haute-Maurienne, French Alps, 1960-2018 avalanche records.
- **Key findings:** Stability indices raised detection from about 65% to 76%, but precision stayed very low (about 3.3%) because avalanches are rare and records are incomplete.
- **Relevance to Colorado project:** A realistic warning for any avalanche-occurrence model built on CAIC records: expect class imbalance and low precision.

---

## Methods and tools worth adopting

- **SNOWPACK + MeteoIO (SLF, open source):** Point and gridded runs, outputs SK38, RTA, rc and P_unstable. Same model CAIC uses, so results are comparable. https://code.wsl.ch/snow-models/snowpack
- **Crocus / SURFEX (open):** Alternative with an ensemble and data assimilation ecosystem (Meteo-France CEN). Useful for model spread.
- **AWSM / SMRF / iSnobal (USDA-ARS, Python, Docker):** Gridded SWE and depth for Colorado basins. Use for depth constraint or cross-checking, not stratigraphy.
- **R packages from SFU (Herla):** `sarp.snowprofile`, `sarp.snowprofile.alignment` (CRAN) for reading SNOWPACK .pro files, DTW alignment, averaging and clustering. Fits a tidyverse and Shiny workflow.
- **Forcing:** HRRR (3 km, hourly; archived on AWS, easy access via the Python `herbie` package or direct GRIB2 reads with `terra`). Bias-correct precipitation and shortwave radiation (Palomaki and Miller 2023; Bellaire et al. 2011). Alternatives: CAIC's WRF, gridded reanalyses (e.g., gridMET, ERA5-Land) for multi-decade runs.
- **Snow depth constraint:** NOHRSC national snow analysis / SNODAS (as CAIC does), ASO lidar where flown, SNOTEL depth and SWE for validation.
- **Validation data:** SNOTEL and CAIC/NRCS stations for depth; CAIC field profiles and avalanche observations for stratigraphy and stability. Use DTW similarity (Herla 2021) and the confusion-matrix layer design (Herla 2024).
- **Spatial design:** Follow CAIC: grid points above about 2800 m, five virtual slopes (flat + N/E/S/W at 38 degrees), grouped by forecast polygon and elevation band (BTL/NTL/ATL). Summarize as percent of points with an unstable persistent layer (Herla 2025).

## Open gaps

- No peer-reviewed validation of gridded SNOWPACK persistent weak layer detection in Colorado's continental snowpack. CAIC (2023) reported only qualitative results.
- HRRR precipitation and radiation biases in Colorado terrain, and their effect on depth hoar and facet growth, are not quantified for snowpack stratigraphy.
- Wind redistribution is usually turned off in gridded runs, yet wind loading and scouring drive much of Colorado's above-treeline hazard.
- Facet and crust layers have high false alarm rates (Herla 2024). Stability indices and the RF model were trained mostly on Swiss data and may not transfer to shallow continental snowpacks.
- Linking simulated instability to observed avalanche occurrence suffers from rare events and incomplete records (Viallon-Galinier 2023), which also applies to CAIC data.
- Few studies quantify uncertainty with ensembles of forcing (e.g., HRRR vs WRF vs reanalysis) for stability outputs.
