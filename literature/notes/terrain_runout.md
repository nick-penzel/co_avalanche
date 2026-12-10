# Avalanche terrain, release areas, and runout modeling (spatial/GIS)

PDFs: `literature/papers/terrain_runout/`. Last updated 2026-12-10.

## Overview

Large-scale avalanche terrain mapping is now a standard model chain: (1) a DEM-based potential release area (PRA) model that scores cells by slope, roughness, wind shelter, and forest cover; (2) a runout model that spreads mass downslope from the PRAs, either with a physics-based model (RAMMS, Voellmy friction) or a cheap data-based model built on the old alpha (runout angle) idea (Flow-Py, GPP); and (3) a classification step that turns release and runout outputs into a product, such as hazard indication maps (Switzerland) or ATES classes 0 to 4 (Norway, Canada, Austria). The core open stack is Veitinger's fuzzy-logic PRA plus Flow-Py (now `com4FlowPy` inside AvaFrame), packaged together in AutoATES.

Main sensitivities: forest representation (the biggest single source of error in ATES and runout maps), PRA thresholds that need local tuning per snow climate, and DEM quality. Resolution matters more for runout physics than for ATES class maps. Colorado already has a direct use case: CAIC is building a statewide runout path layer with fuzzy-logic PRA plus com4FlowPy with forest friction (Foley et al. 2026), and CAIC data links start-zone terrain type to wet slab timing (Levy et al. 2026).

---

## Papers

### 1. Veitinger et al. 2016: fuzzy-logic PRA
- **Citation:** Veitinger, J., Purves, R. S., and Sovilla, B. (2016). Potential slab avalanche release area identification from estimated winter terrain: a multi-scale, fuzzy logic approach. *Nat. Hazards Earth Syst. Sci.*, 16, 2211-2225.
- **DOI:** https://doi.org/10.5194/nhess-16-2211-2016
- **PDF:** `Veitinger2016_PRA_FuzzyLogic.pdf`
- **Methods:** Fuzzy membership functions (Cauchy) for slope, multi-scale roughness (vector ruggedness at scales that mimic snow smoothing terrain), and wind shelter index, combined with a fuzzy AND operator into a continuous 0 to 1 PRA score. Wind direction scenarios are possible.
- **Data:** 2 m DEM, historical avalanche release areas from Davos, Switzerland.
- **Key findings:** Beat a slope-only approach, especially for frequent avalanches. Snow depth scenarios change PRA size and location. Not a forecasting tool, since there is no snowpack stability.
- **Relevance to Colorado project:** This is the PRA model used by AutoATES and by CAIC. Code: https://github.com/jocha81/Avalanche-release (Python).

### 2. Bühler et al. 2013: automated PRA from DEMs
- **Citation:** Bühler, Y., Kumar, S., Veitinger, J., Christen, M., Stoffel, A., and Snehmani (2013). Automated identification of potential snow avalanche release areas based on digital elevation models. *Nat. Hazards Earth Syst. Sci.*, 13, 1321-1335.
- **DOI:** https://doi.org/10.5194/nhess-13-1321-2013
- **PDF:** `Buhler2013_AutomatedPRA_DEM.pdf`
- **Methods:** Rule-based PRA in Python/ArcGIS using slope, curvature, roughness, and forest cover from airborne data.
- **Data:** High-resolution DEMs. Validated against 56 years of avalanche records near Davos, then applied to the Rohtang tunnel road in India.
- **Key findings:** Simple DEM rules plus a forest mask capture most mapped release areas. Useful where records are sparse.
- **Relevance to Colorado project:** A simple threshold-based baseline to compare against fuzzy PRA.

### 3. Bühler et al. 2018: PRA validation and object-based PRA
- **Citation:** Bühler, Y., von Rickenbach, D., Stoffel, A., Margreth, S., Stoffel, L., and Christen, M. (2018). Automated snow avalanche release area delineation: validation of existing algorithms and proposition of a new object-based approach for large-scale hazard indication mapping. *Nat. Hazards Earth Syst. Sci.*, 18, 3235-3251.
- **DOI:** https://doi.org/10.5194/nhess-18-3235-2018
- **PDF:** `Buhler2018_PRA_Validation_ObjectBased.pdf`
- **Methods:** Tuned and compared published PRA algorithms (Voellmy slope rule, Veitinger 2016, Bühler 2013). Proposed an object-based image analysis (OBIA, eCognition) approach that segments terrain on slope (about 28 to 60 degrees), ruggedness, aspect, and fold, which separates PRAs into discrete objects. Also estimated release depth d0 for RAMMS.
- **Data:** swissALTI3D DEM. Ski-patrol avalanche maps from three Davos-area resorts.
- **Key findings:** None of the earlier algorithms split terrain into individual release areas. OBIA did, and it enables thousands of automated RAMMS runs.
- **Relevance to Colorado project:** Validation design to copy if we have mapped CAIC release polygons. Discrete PRA objects matter for per-path runout.

### 4. Bühler et al. 2022: statewide hazard indication mapping
- **Citation:** Bühler, Y., Bebi, P., Christen, M., Margreth, S., Stoffel, L., Stoffel, A., Marty, C., Schmucki, G., Caviezel, A., Kühne, R., Wohlwend, S., and Bartelt, P. (2022). Automated avalanche hazard indication mapping on a statewide scale. *Nat. Hazards Earth Syst. Sci.*, 22, 1825-1843.
- **DOI:** https://doi.org/10.5194/nhess-22-1825-2022
- **PDF:** `Buhler2022_StatewideHazardIndication.pdf`
- **Methods:** OBIA PRA plus release depth from snow climatology plus RAMMS (large-scale version) for eight scenarios (frequent to very rare return periods, each with and without forest). About 2 million simulations. Forest release probability from tree height and gap thresholds on 5 m cells.
- **Data:** 2 m swissALTI3D resampled to 5 m, forest inventory and vegetation height models, snow station data, canton of Grisons (7105 km2).
- **Key findings:** 47% to 67% of the canton can be reached by avalanches, depending on the scenario. Without forest, about 20% more area is exposed. Validated against official hazard maps, expert review, and satellite avalanche inventories.
- **Relevance to Colorado project:** The best template for a statewide, return-period-based risk layer. Grisons (about 7,100 km2) is smaller than Colorado's avalanche terrain, so compute cost scales up. Shows forest on/off as a scenario variable.

### 5. D'Amboise et al. 2022: Flow-Py
- **Citation:** D'Amboise, C. J. L., Neuhauser, M., Teich, M., Huber, A., Kofler, A., Perzl, F., Fromm, R., Kleemayr, K., and Fischer, J.-T. (2022). Flow-Py v1.0: a customizable, open-source simulation tool to estimate runout and intensity of gravitational mass flows. *Geosci. Model Dev.*, 15, 2423-2439.
- **DOI:** https://doi.org/10.5194/gmd-15-2423-2022
- **PDF:** `DAmboise2022_FlowPy.pdf`
- **Methods:** Data-based runout model. Routing spreads flux to downslope neighbors, weighted by slope with a Holmgren exponent and a persistence term. Stopping uses an energy line set by the alpha angle (runout angle), with a velocity cap (z_delta max). Outputs: extent, z_delta (energy line height, an intensity proxy), flux, travel length.
- **Data:** DEM plus release raster. Generic test topographies and a regional avalanche case study in Austria.
- **Key findings:** Only four main parameters. Fast enough for regional scale. Modular, so forest friction and backtracking (which forest protects what) can be added.
- **Relevance to Colorado project:** The runout engine used by AutoATES and CAIC. Code: https://github.com/avaframe/FlowPy (v1); current version is `com4FlowPy` in AvaFrame (https://github.com/OpenNHM/AvaFrame).

### 6. Wichmann 2017: Gravitational Process Path (GPP)
- **Citation:** Wichmann, V. (2017). The Gravitational Process Path (GPP) model (v1.0): a GIS-based simulation framework for gravitational processes. *Geosci. Model Dev.*, 10, 3309-3327.
- **DOI:** https://doi.org/10.5194/gmd-10-3309-2017
- **PDF:** `Wichmann2017_GPP.pdf`
- **Methods:** Mass-point model with configurable components: process path (random walk, multiple flow direction), runout length (geometric gradient or angle of reach, Perla-type 1-parameter friction model, PCM 2-parameter friction model), sink filling, and deposition.
- **Data:** DTM plus release cells. Examples for rockfall, debris flow, and avalanche.
- **Key findings:** A single open tool covers both regional susceptibility mapping and scenario runs. Part of SAGA GIS.
- **Relevance to Colorado project:** An alternative to Flow-Py that can be called from R through SAGA (`Rsagacmd` or `RSAGA`).

### 7. Lied and Bakkehøi 1980: alpha-beta model (classic)
- **Citation:** Lied, K., and Bakkehøi, S. (1980). Empirical calculations of snow-avalanche run-out distance based on topographic parameters. *Journal of Glaciology*, 26(94), 165-177.
- **DOI:** https://doi.org/10.3189/S0022143000010704
- **PDF:** `Lied1980_AlphaBeta_Runout.pdf`
- **Methods:** Regression of the alpha angle (top of release to end of runout) on path geometry: beta (angle from the release top to the point where the slope first drops to 10 degrees), H, y'', and release slope.
- **Data:** 423 Norwegian avalanches, regression on 111 paths.
- **Key findings:** Alpha is predicted from beta and other terms (r = 0.95, SD 2.3 degrees). Later Norwegian work simplified this to a regression of alpha on beta alone, which is the form most tools use.
- **Relevance to Colorado project:** The baseline for runout. The alpha angle is the main parameter in Flow-Py and AutoATES. Colorado or US-specific alpha-beta coefficients would need local calibration from path data.

### 8. Larsen et al. 2020: AutoATES v1.0 (Norway)
- **Citation:** Larsen, H. T., Hendrikx, J., Slåtten, M. S., and Engeset, R. V. (2020). Developing nationwide avalanche terrain maps for Norway. *Natural Hazards*, 103, 2829-2847.
- **DOI:** https://doi.org/10.1007/s11069-020-04104-7
- **PDF:** not downloaded. The paper is CC-BY open access, but automated download from Springer and Montana State ScholarWorks was blocked. Download it manually from the DOI.
- **Methods:** First fully automated ATES: slope-based PRA plus a TauDEM/alpha-angle runout, then classification into ATES classes.
- **Data:** Norwegian national 10 m DEM. Compared against manual ATES maps.
- **Key findings:** Good agreement in open terrain, mixed results in forest.
- **Relevance to Colorado project:** Origin of AutoATES. Shows forest as the weak point.

### 9. Schumacher et al. 2022: forest attributes for AutoATES
- **Citation:** Schumacher, J., Toft, H. B., McLean, J. P., Hauglin, M., Astrup, R., and Breidenbach, J. (2022). The utility of forest attribute maps for automated Avalanche Terrain Exposure Scale (ATES) modelling. *Scandinavian Journal of Forest Research*, 37, 264-275.
- **DOI:** https://doi.org/10.1080/02827581.2022.2096921
- **PDF:** not downloaded (paywalled journal version). A preprint is listed on Zenodo (https://doi.org/10.5281/zenodo.6106389), but the download returned 403 to automated requests.
- **Methods:** Added forest attribute maps (canopy height from lidar or photogrammetry, with a roughly 5 m height threshold on the nDSM) to AutoATES and compared with expert maps.
- **Data:** Norwegian forest resource maps, two study areas.
- **Key findings:** Including forest data clearly improves ATES accuracy in treed terrain.
- **Relevance to Colorado project:** Colorado start zones sit near or below treeline, so a canopy layer is required.

### 10. Toft et al. 2024: AutoATES v2.0
- **Citation:** Toft, H. B., Sykes, J., Schauer, A., Hendrikx, J., and Hetland, A. (2024). AutoATES v2.0: Automated Avalanche Terrain Exposure Scale mapping. *Nat. Hazards Earth Syst. Sci.*, 24, 1779-1793. (Discussion preprint nhess-2023-114, 2023.)
- **DOI:** https://doi.org/10.5194/nhess-24-1779-2024
- **PDF:** `Toft2024_AutoATESv2.pdf`
- **Methods:** Veitinger-type fuzzy PRA with an added forest membership function (stem density, percent canopy cover, or basal area), a binary PRA cutoff (0.15), Flow-Py runout with alpha angles for each class, and a post-forest classification step. Fully open source.
- **Data:** 10 m DEMs, forest density rasters. Validated against expert consensus ATES maps at Bow Summit and Connaught Creek, Canada.
- **Key findings:** F1 score improved from 64% to 77% (Bow Summit) and from 40% to 71% (Connaught Creek) compared with v1. The main limitation is picking parameters for each region and climate.
- **Relevance to Colorado project:** The most direct off-the-shelf model for a Colorado ATES layer. Code: https://github.com/AutoATES/AutoATES-v2.0. A v3.0 snapshot (MIT license, ISSW 2026) is at https://github.com/AutoATES/autoATES-v3.0-issw. It uses canopy cover 0 to 100 as input, typical and infrequent PRA scenarios, and com4FlowPy with alpha 30 and 18 degrees.

### 11. Sykes et al. 2022: PRA in data-sparse, forested terrain
- **Citation:** Sykes, J., Haegeli, P., and Bühler, Y. (2022). Automated snow avalanche release area delineation in data-sparse, remote, and forested regions. *Nat. Hazards Earth Syst. Sci.*, 22, 3247-3270.
- **DOI:** https://doi.org/10.5194/nhess-22-3247-2022
- **PDF:** `Sykes2022_PRA_ForestedDataSparse.pdf`
- **Methods:** Built DEMs and forest cover from optical satellite stereo imagery. Added forest to the fuzzy PRA. Validated against PRA polygons sketched by local guides, with an approach that accounts for uncertainty in recall.
- **Data:** Remote Columbia Mountains, BC. No prior lidar.
- **Key findings:** Forest plus local tuning raised correctly modeled validation polygons by 11.7 percentage points and cut underestimation by 14.8 points.
- **Relevance to Colorado project:** Shows how to validate PRA using forecaster or guide knowledge (for example, CAIC forecasters) when release inventories are thin. Code is on Zenodo (https://doi.org/10.5281/zenodo.5884351).

### 12. Sykes et al. 2024: AutoATES validation and DEM effects
- **Citation:** Sykes, J., Toft, H., Haegeli, P., and Statham, G. (2024). Automated Avalanche Terrain Exposure Scale (ATES) mapping: local validation and optimization in western Canada. *Nat. Hazards Earth Syst. Sci.*, 24, 947-971.
- **DOI:** https://doi.org/10.5194/nhess-24-947-2024
- **PDF:** `Sykes2024_AutoATES_CanadaValidation.pdf`
- **Methods:** Tuned AutoATES against benchmark maps from three experts. Tested DEM types (lidar, stereo photogrammetry, national topographic DEM) at 5 to 26 m.
- **Data:** Connaught Creek (Glacier NP, BC) and Bow Summit (Banff NP, AB).
- **Key findings:** AutoATES matched the benchmark over 74.5% and 84.4% of each area. Manual expert maps matched at 76.1% and 84.8%, so the model performs about as well as a human mapper. DEM type and resolution had little effect on ATES accuracy (74.5% plus or minus 1%).
- **Relevance to Colorado project:** Suggests 10 m USGS 3DEP is adequate for ATES-style maps. Save 1 m lidar for runout or physics work.

### 13. Statham and Campbell 2025: ATES v.2 (standard)
- **Citation:** Statham, G., and Campbell, C. (2025). The Avalanche Terrain Exposure Scale (ATES) v.2. *Nat. Hazards Earth Syst. Sci.*, 25, 1113-1137.
- **DOI:** https://doi.org/10.5194/nhess-25-1113-2025
- **PDF:** `Statham2025_ATESv2.pdf`
- **Methods:** Review and revision of the ATES technical specifications and communication models.
- **Data:** 20 years of ATES practice.
- **Key findings:** Five classes (0 non-avalanche to 4 extreme). Glaciation removed as an input. Slope angle terminology bands: below 15, 15 to 25, 25 to 35, 35 to 45, and above 45 degrees. Gives guidance for both GIS and field mappers.
- **Relevance to Colorado project:** The class definitions to target if we produce ATES output. Cite for terminology.

### 14. Harvey et al. 2018: Swiss avalanche terrain maps
- **Citation:** Harvey, S., Schmudlach, G., Bühler, Y., Dürr, L., Stoffel, A., and Christen, M. (2018). Avalanche terrain maps for backcountry skiing in Switzerland. *Proceedings, International Snow Science Workshop*, Innsbruck, Austria.
- **URL:** https://www.dora.lib4ri.ch/wsl/dload/wsl:18896/PDF/view
- **PDF:** `Harvey2018_AvalancheTerrainMaps_Switzerland.pdf`
- **Methods:** PRA, remote-triggering zones, RAMMS::EXTENDED runout for size 3 avalanches, and fall simulations for consequence terrain (terrain traps). Two map types: thematic classes and a continuous severity score.
- **Data:** High-resolution swissALTI3D, all of the Swiss Alps and Jura.
- **Key findings:** Fully automated recreation-focused terrain maps that add consequence (burial or trauma) to exposure. These became the SLF "avalanche terrain" layer used in route planning.
- **Relevance to Colorado project:** A model for a risk-visualization layer that combines likelihood (PRA) with consequence (terrain traps, cliffs). This is closer to what drives fatalities than ATES alone.

### 15. Bühler et al. 2011: DEM resolution sensitivity (RAMMS)
- **Citation:** Bühler, Y., Christen, M., Kowalski, J., and Bartelt, P. (2011). Sensitivity of snow avalanche simulations to digital elevation model quality and resolution. *Annals of Glaciology*, 52(58), 72-80.
- **DOI:** https://doi.org/10.3189/172756411797252121
- **PDF:** `Buhler2011_DEM_Sensitivity.pdf`
- **Methods:** RAMMS runs with fixed parameters on DEMs of different sources and resolutions.
- **Data:** Documented 2007/08 Davos events and the Vallée de la Sionne test site.
- **Key findings:** DEM resolution and quality strongly affect flow path, runout, and pressure. About 25 m is enough for large avalanches, but DEMs must be checked for artifacts.
- **Relevance to Colorado project:** Guidance for choosing between 3DEP 1 m, 1/3 arc-second (about 10 m), and coarser DEMs.

### 16. Miller et al. 2022: DEM source and resolution (RAMMS)
- **Citation:** Miller, A., Sirguey, P., Morris, S., Bartelt, P., Cullen, N., Redpath, T., Thompson, K., and Bühler, Y. (2022). The impact of terrain model source and resolution on snow avalanche modeling. *Nat. Hazards Earth Syst. Sci.*, 22, 2673-2701.
- **DOI:** https://doi.org/10.5194/nhess-22-2673-2022
- **PDF:** `Miller2022_DEM_SourceResolution.pdf`
- **Methods:** RAMMS::EXTENDED on Pleiades satellite photogrammetry versus lidar DEMs at 2, 5, and 15 m.
- **Data:** A large, documented avalanche on Milford Road, New Zealand.
- **Key findings:** Satellite DSMs at 2 m perform close to lidar. Coarser DEMs (5 and 15 m) give runout that is too long and powder clouds that are too large, but with lower peak pressures.
- **Relevance to Colorado project:** Coarse DEMs bias physics-based runout long. Shows that satellite DSMs are an option where 3DEP lidar has gaps.

### 17. Teich et al. 2012: forest effects on runout (data)
- **Citation:** Teich, M., Bartelt, P., Grêt-Regamey, A., and Bebi, P. (2012). Snow avalanches in forested terrain: influence of forest parameters, topography, and avalanche characteristics on runout distance. *Arctic, Antarctic, and Alpine Research*, 44(4), 509-519.
- **DOI:** https://doi.org/10.1657/1938-4246-44.4.509
- **PDF:** `Teich2012_ForestedTerrain_Runout.pdf`
- **Methods:** Statistical analysis of 60 predictors against runout distance.
- **Data:** 43 small to medium avalanches released in forest, plus 44 medium to large avalanches released above treeline and stopping in forest (European Alps).
- **Key findings:** Stem density of small trees (1 to 15 cm diameter) in the start zone shortens runout for avalanches that release in forest. Forest structure did not affect large avalanches from above treeline, but forest still slowed them.
- **Relevance to Colorado project:** Forest friction should differ for in-forest releases and above-treeline releases. This matters for beetle-kill and burned stands in Colorado.

### 18. Teich et al. 2014: forest detrainment in RAMMS
- **Citation:** Teich, M., Fischer, J.-T., Feistl, T., Bebi, P., Christen, M., and Grêt-Regamey, A. (2014). Computational snow avalanche simulation in forested terrain. *Nat. Hazards Earth Syst. Sci.*, 14, 2233-2248.
- **DOI:** https://doi.org/10.5194/nhess-14-2233-2014
- **PDF:** `Teich2014_SimulationForestedTerrain.pdf`
- **Methods:** Calibrated a detrainment coefficient K in RAMMS against observed runout.
- **Data:** 40 well-documented small to medium avalanches in Swiss forests.
- **Key findings:** K varies with forest type, crown closure, vertical structure, and surface cover. Dense spruce gets a higher K than open larch near treeline.
- **Relevance to Colorado project:** A way to parameterize forest by stand type (spruce-fir, lodgepole, aspen) if we use RAMMS-type models.

### 19. Techel et al. 2015: exposure and accident risk factors
- **Citation:** Techel, F., Zweifel, B., and Winkler, K. (2015). Analysis of avalanche risk factors in backcountry terrain based on usage frequency and accident data in Switzerland. *Nat. Hazards Earth Syst. Sci.*, 15, 1985-1997.
- **DOI:** https://doi.org/10.5194/nhess-15-1985-2015
- **PDF:** `Techel2015_RiskFactors_AccidentData.pdf`
- **Methods:** Compared accident locations and dates with recreation activity from crowdsourced tour reports (bergportal.ch, camptocamp.org).
- **Data:** Swiss avalanche accidents and user-generated tour logs.
- **Key findings:** Accident odds rise with danger level and with persistent weak layer snowpacks, not with weekend or weather. Less-visited inner-alpine regions have a high share of accidents.
- **Relevance to Colorado project:** Risk needs an exposure denominator. Strava, CalTopo, or skimo traffic data could play this role in Colorado, whose continental snowpack has persistent weak layers.

### 20. Levy et al. 2026: start-zone terrain and wet slabs in Colorado
- **Citation:** Levy, B., Simenhois, R., Peitzsch, E. H., and Greene, E. (2026). Start-zone terrain and the occurrence and timing of wet slab avalanches in Colorado. *Proceedings, International Snow Science Workshop*, Whistler, BC, Canada.
- **DOI:** https://doi.org/10.15788/1790098944
- **PDF:** `Levy2026_StartZoneTerrain_WetSlabs_Colorado.pdf`
- **Methods:** Classified start zones into five terrain categories. Rank-based tests and Bayesian hierarchical timing models.
- **Data:** 717 wet slab avalanches from the CAIC database, 2011 to 2025.
- **Key findings:** About 64% released in rocky start zones and about 4% on open slopes. Rocky zones release about 5 days earlier. Latitude shifts timing by 3 to 4 weeks from southern to northern Colorado. Cornice start zones are active before mid-May.
- **Relevance to Colorado project:** Direct Colorado evidence that start-zone substrate (rock or cliff) matters. Suggests adding a rock-fraction layer to PRA for wet-snow scenarios.

### 21. Foley et al. 2026: CAIC statewide runout path delineation
- **Citation:** Foley, V., Cooperstein, M., and Greene, E. (2026). Systematic avalanche runout path delineation for mountain hazard communication. Poster, Natural Hazards Workshop, Broomfield, CO, June 2026.
- **URL:** https://hazards.colorado.edu/uploads/poster_session/Foley_2026NHWPoster.pdf
- **PDF:** `Foley2026_CAIC_RunoutPathDelineation.pdf` (one-page poster, not peer reviewed)
- **Methods:** Fuzzy-logic PRA (Werner's gamma operator), threshold and segment, then AvaFrame com4FlowPy with forest friction, then polygonize. Targets R4 (large for the path) runout. Uses a Colorado canopy product.
- **Data:** Colorado terrain and canopy data. 41 forecaster-drawn reference paths.
- **Key findings:** Median IoU 0.77 and Dice 0.81. Median underprediction of 9% of reference area. Over-runs come from extra start zones and secondary channels. Canopy data underestimates disturbed (fire, beetle, drought) stands, so the model over-runs where dead trees still slow flow. The layer covers transport corridors now and is planned for all CAIC forecast areas by fall 2026.
- **Relevance to Colorado project:** The closest existing product. We should get this layer or reproduce the workflow rather than start from scratch. Its IoU and Dice comparison against forecaster paths is a good validation template.

### Paywalled or not downloaded (verified)
- **Christen, M., Kowalski, J., and Bartelt, P. (2010).** RAMMS: Numerical simulation of dense snow avalanches in three-dimensional terrain. *Cold Regions Science and Technology*, 63, 1-14. https://doi.org/10.1016/j.coldregions.2010.04.005. Not downloaded (paywalled). The standard reference for RAMMS: depth-averaged Voellmy-Salm model, about 1000 citations. RAMMS is commercial software, so it is less practical than Flow-Py for an open pipeline.
- **Thumlert, S., and Haegeli, P. (2018).** Describing the severity of avalanche terrain numerically using the observed terrain selection practices of professional guides. *Natural Hazards*, 91, 89-115. https://doi.org/10.1007/s11069-017-3113-y. Not downloaded (paywalled). Uses GPS tracks from guides to build a numerical terrain severity index from slope, PRA, runout, and terrain traps. A link between terrain metrics and human exposure.
- **Guy, Z. M., and Birkeland, K. W. (2013).** Relating complex terrain to potential avalanche trigger locations. *Cold Regions Science and Technology*, 86, 1-13. https://doi.org/10.1016/j.coldregions.2012.10.008. Not downloaded (paywalled). Montana study on where skier triggering is likely relative to terrain complexity (convexities, thin spots near rocks).
- **Larsen et al. 2020** and **Schumacher et al. 2022**: see entries 8 and 9.

---

## Methods and tools worth adopting

**Open code**
- PRA (fuzzy logic): https://github.com/jocha81/Avalanche-release (Veitinger). The AutoATES repos include an updated PRA with forest.
- AutoATES: https://github.com/AutoATES/AutoATES-v2.0. v3.0 snapshot (MIT): https://github.com/AutoATES/autoATES-v3.0-issw. Workshop notebooks and data: https://github.com/AutoATES/issw2026-autoates-workshop.
- Flow-Py and com4FlowPy: https://github.com/avaframe/FlowPy and AvaFrame (https://github.com/OpenNHM/AvaFrame). AvaFrame also has a 2D dense-flow model (com1DFA), an open alternative to RAMMS.
- GPP in SAGA GIS. Can be called from R with `Rsagacmd`.

**Data for Colorado**
- DEM: USGS 3DEP. Use 1/3 arc-second (about 10 m) seamless for statewide PRA and ATES (Sykes et al. 2024 found 5 to 26 m works about equally well). Use 1 m lidar where available for runout or path-scale work (Miller 2022, Bühler 2011). Access in R through `terra::rast()` on the USGS/AWS cloud-optimized GeoTIFFs and VRTs, or `elevatr::get_elev_raster()`.
- Canopy: AutoATES v3 expects canopy cover 0 to 100. Candidates are the USFS/NLCD Tree Canopy Cover, LANDFIRE canopy cover and height, or a lidar-derived nDSM (5 m height threshold, as in Schumacher 2022). Flag disturbed stands (burn severity from MTBS, beetle-kill aerial surveys), since CAIC found they cause over-runs.
- Validation: CAIC avalanche observations and forecaster-drawn path polygons, plus Sentinel-1 or SPOT avalanche detections if available.

**Implementation in R (terra and sf)**
- Slope, aspect, roughness: `terra::terrain(dem, c("slope","aspect","TRI"))`. Vector ruggedness measure (VRM) as in Sappington 2007 can be computed from unit normal vectors with `terra::focal()` at several window sizes, which reproduces Veitinger's multi-scale roughness.
- Wind shelter index: `terra::focal()` with a custom function giving the maximum upwind angle within a sector and radius (Plattner et al.), or use `spatialEco` helpers.
- Fuzzy membership: Cauchy bell function `1 / (1 + ((x - c)/a)^(2b))` with `terra::app()`. Combine with a fuzzy AND (min) or a gamma operator in a few lines of raster algebra.
- PRA objects: threshold the score, then `terra::patches()` and `terra::as.polygons()`, and filter by area with `sf`.
- Runout: run com4FlowPy (Python) through `reticulate` or `system2()`, then read the outputs with `terra`. A quick alpha-angle check in R: compute the energy line reach from each PRA top along flow paths. Get flow paths from `whitebox::wbt_d8_pointer()` and `wbt_trace_downslope_flowpaths()`, then apply alpha-beta along profiles extracted with `terra::extract()` on `sf` lines.
- Validation metrics: IoU and Dice between modeled and reference polygons with `sf::st_intersection()` and `st_union()` areas. Use F1 for ATES class agreement, matching Toft 2024 and Foley 2026.
- Visualization: `leaflet` with ATES colors or PRA probability tiles, plus runout polygons and flow-path intensity (z_delta).

---

## Open gaps
- **No published US or Colorado calibration** of PRA fuzzy parameters, alpha angles, or Flow-Py forest friction. CAIC's work is poster-level so far. Colorado's continental snowpack and high treeline (about 3,500 m) differ from Alpine, Norwegian, and Canadian test sites.
- **Disturbed forests** (beetle kill, wildfire) are poorly represented by canopy cover products. This affects both release (gaps) and runout (standing dead trees still slow flow).
- **Static terrain vs. dynamic hazard:** ATES and PRA ignore snowpack. Joining them with forecast danger, avalanche problem type, or snowpack models (for example, the rocky start zones for wet slabs in Levy 2026) is mostly untested.
- **Exposure data:** Few studies pair terrain maps with where people actually travel in the US (Techel 2015 and Thumlert and Haegeli 2018 are examples from elsewhere). Risk maps need usage data.
- **Validation data:** Mapped release and runout inventories are sparse in Colorado. Forecaster-drawn paths have their own variability (Foley 2026).
- **Return periods:** The US has no equivalent of Bühler 2022's frequency scenarios tied to snow climatology (3-day snow depth increase, d0) for Colorado.
