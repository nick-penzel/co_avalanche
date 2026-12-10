# Literature and methods repository

Literature review for modeling Colorado avalanches and visualizing risk. Compiled Dec 2026. About 120 papers reviewed, 91 open-access PDFs stored locally in `papers/` (git-ignored).

| Topic | Notes | Papers | Local PDFs |
|---|---|---|---|
| Statistical and ML forecasting | [notes/forecasting_ml.md](notes/forecasting_ml.md) | 19 | `papers/forecasting_ml/` |
| Snowpack modeling and stability | [notes/snowpack_modeling.md](notes/snowpack_modeling.md) | 27 | `papers/snowpack_modeling/` |
| Terrain, release areas, runout, ATES | [notes/terrain_runout.md](notes/terrain_runout.md) | 24 | `papers/terrain_runout/` |
| Colorado climatology, fatalities, climate change, data | [notes/colorado_climate.md](notes/colorado_climate.md) | 28 | `papers/colorado_climate/` |
| Risk, communication, human factors, remote sensing | [notes/risk_viz_remote_sensing.md](notes/risk_viz_remote_sensing.md) | 23 | `papers/risk_viz_remote_sensing/` |

Each notes file has an overview, one entry per paper (citation, DOI, methods, data, findings, Colorado relevance), tools worth adopting, and open gaps. Papers that span topics have one PDF and are cross-referenced (e.g. Mayer 2022/2023 and Viallon-Galinier 2023 in `forecasting_ml/`, Snook 2023 in `colorado_climate/`).

## Key facts for Colorado

- Persistent and deep persistent slabs cause about 87 to 90% of Colorado avalanche deaths but only about 15% of recorded avalanches (Logan and Greene 2014, 2016).
- Colorado has the most US avalanche deaths: 328 of 1,277 since 1950-51.
- CAIC runs SNOWPACK on a 2 km in-house WRF grid over 103 forecast polygons since 2022-23. WRF snow depth ran too high and made the snowpack look too stable; NOHRSC depth fixed it (Snook 2023).
- CAIC is building statewide runout paths with fuzzy PRA + Flow-Py + forest friction (Foley 2026). Coverage is planned for all forecast areas by fall 2026.
- Tree rings (Peitzsch 2026, 1698 to 2020): large avalanche years are less likely since 1900, but since 1988 big cycles favor average or low snow years with a dry December and wet March.
- Swiss ML danger models match published danger levels 70 to 78% of the time but do worst with persistent weak layers. No peer-reviewed ML forecasting model exists for Colorado.

## Candidate modeling chain

1. **Forcing.** HRRR or WRF (bias-corrected precip and shortwave), SNOTEL and CAIC stations, depth constrained by SNODAS/NOHRSC or ASO lidar.
2. **Snowpack.** SNOWPACK on CAIC polygons by elevation band and aspect. Outputs: weak layer presence, P_unstable (Mayer 2022), critical crack length (Richter 2019). Summarize per zone like Herla 2025. R: `sarp.snowprofile`, `sarp.snowprofile.alignment`.
3. **Hazard prediction.** Random forest or boosted trees on snowpack + weather features (days since loading, new snow, atmospheric river flags) against CAIC observed avalanches and danger ratings. Leave-one-season-out CV, PR-AUC and F1, new-snow baseline. R: `tidymodels`, `ranger`, `themis`, `shapviz`.
4. **Terrain.** 10 m 3DEP DEM statewide (1 m lidar for single paths), fuzzy PRA, Flow-Py runout, AutoATES v3 classes. Canopy needs correction for beetle kill and burns.
5. **Risk.** Relative risk = hazard x terrain exposure class x in-forecast aspect/elevation zone, using the Winkler 2021 multipliers (about 4x per danger step, 6x inside the forecast zone) as a starting point.
6. **Validation.** CAIC observations, plus Sentinel-1 detections for large avalanches (D3+ detected about 65% of the time in Wyoming and Utah).
7. **Visualization.** Shiny + leaflet. Aspect-elevation rose per avalanche problem next to the map (Fisher 2021). Non-linear danger legend because users read the 1 to 5 scale as linear (Morgan 2023). Plain-language advice with a short reason.

## Main gaps this project could fill

- ML hazard model for Colorado's persistent-slab-dominated snowpack.
- Validation of gridded SNOWPACK weak-layer detection in Colorado, and how HRRR errors affect simulated layering.
- PRA, alpha angle, and forest friction settings calibrated for Colorado terrain and high treeline.
- Colorado risk per exposure estimate (accidents relative to backcountry use).
- Sentinel-1 avalanche detection tested in a continental snowpack.

## Worth downloading manually

Open access, but publishers blocked automated download. DOIs are in the notes.

- Statham et al. 2018, Conceptual Model of Avalanche Hazard, 10.1007/s11069-017-3070-5
- Larsen et al. 2020, AutoATES v1, 10.1007/s11069-020-04104-7
- Keskinen et al. 2022, Sentinel-1 detection in Wyoming and Utah, 10.1016/j.coldregions.2022.103558
- Ballesteros-Cánovas et al. 2018, PNAS, 10.1073/pnas.1716913115
- Havens et al. 2020, AWSM; Hedrick et al. 2018, lidar into iSnobal; Morin et al. 2020 (journal version)
- Birkeland, Greene and Logan 2017, 10.1016/j.wem.2017.06.009
