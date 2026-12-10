# Colorado and Intermountain West avalanche climatology, data, and climate change

PDFs: `literature/papers/colorado_climate/`

## Overview

Colorado has a continental snow climate (Mock and Birkeland 2000): cold, dry, shallow snowpacks that grow faceted grains and depth hoar early in the season. The result is a hazard dominated by persistent and deep persistent slabs. CAIC data show these two problems cause roughly 87 to 90% of Colorado avalanche deaths while making up only about 15% of recorded avalanches (Logan and Greene 2014, 2016). Colorado leads the US in avalanche deaths: 328 of 1,277 from 1950-51 to 2025-26 (about 26%), with 54 deaths in the last 10 seasons (CAIC statistics page, checked Dec 2026). National deaths have stayed roughly flat since the mid-1990s while backcountry use grew about 8-fold (Birkeland et al. 2017).

On climate, the strongest Colorado evidence comes from the tree-ring work of Peitzsch and colleagues, built after the March 2019 cycle. Since 1900 the probability of large regional avalanches has dropped along with snowpack. Since 1988, though, large cycles have come more often in average or low snow years (a weak early-season base, then a wet March) than in big snow years. So the hazard is shifting in kind, not disappearing. This matches the global review by Eckert et al. (2024): less activity at low elevations, more wet snow avalanches, and activity moving upslope. Highway avalanche work (CDOT with CAIC) is the main infrastructure angle. CDOT says it monitors and controls 278 of 522 known paths above Colorado highways and is moving toward remote avalanche control systems (RACS) and radar detection.

## Papers

### Snow climate classification

**1. Mock, C.J., and Birkeland, K.W. (2000).** Snow avalanche climatology of the western United States mountain ranges. *Bulletin of the American Meteorological Society*, 81(10), 2367-2392.
- DOI: https://doi.org/10.1175/1520-0477(2000)081<2367:SACOTW>2.3.CO;2
- PDF: not downloaded (not open access per OpenAlex; AMS site blocked automated download)
- Methods: Classifies each winter as maritime, intermountain (transitional), or continental using a simple rule-based algorithm on Dec to Mar weather at high-elevation stations (snowfall, SWE, temperature, rain, depth).
- Data: Long-term high-elevation weather/snow sites across the western US.
- Key findings: Sets the coastal / intermountain / continental scheme used across US avalanche work. Colorado sites are mostly continental; the snow climate at a site can change from year to year.
- Relevance: This is the standard way to label snow climate in Colorado. The decision rules can be re-run by season on SNOTEL data to classify snow climate at the zone level.

**2. Haegeli, P., and McClung, D.M. (2007).** Expanding the snow-climate classification with avalanche-relevant information: initial description of avalanche winter regimes for southwestern Canada. *Journal of Glaciology*, 53(181), 266-276.
- DOI: https://doi.org/10.3189/172756507782202801
- PDF: `Haegeli2007_AvalancheWinterRegimes.pdf`
- Methods: Classifies persistent weak layer types and their sequence through the season; proposes "avalanche winter regimes" alongside the classic snow climates.
- Data: Canadian Avalanche Association InfoEx observations, winters 1996/97 to 2001/02.
- Key findings: Average weather does not capture avalanche hazard. Which weak layers form, and when, matters more. Three preliminary regimes were identified.
- Relevance: Supports describing Colorado seasons by weak-layer history (e.g., early-season facets) rather than by total snow alone.

**3. Shandro, B., and Haegeli, P. (2018).** Characterizing the nature and variability of avalanche hazard in western Canada. *Natural Hazards and Earth System Sciences*, 18, 1141-1158.
- DOI: https://doi.org/10.5194/nhess-18-1141-2018
- PDF: `Shandro2018_AvalancheHazardWesternCanada.pdf`
- Methods: Self-organizing maps (SOMs) on daily bulletin hazard assessments (avalanche problems, likelihood, size) to find typical hazard situations, then seasonal prevalence by region and elevation band.
- Data: Avalanche Canada public bulletins since 2009/10 (CMAH format).
- Key findings: Gives a quantitative, problem-based description of avalanche climate that varies by season and region.
- Relevance: The same method could run on CAIC forecasts (avalanche.org API, CMAH format since 2013-14) to map Colorado hazard climatology by zone.

### Colorado avalanche climatology and CAIC research

**4. Logan, S., and Greene, E. (2014).** The distribution of fatalities by avalanche problem in Colorado, 1998-99 to 2012-13. *Proceedings ISSW 2014*, Banff, 374-380.
- URL: https://arc.lib.montana.edu/snow-science/item/2075
- PDF: `Logan2014_ColoradoFatalitiesByAvalancheProblem.pdf`
- Methods: Assigned an avalanche problem type to each fatal accident.
- Data: 80 fatal accidents (89 deaths), CAIC accident records.
- Key findings: Persistent slab caused about 2/3 of deaths, deep persistent slab about 1/5, and the two together about 87%. Wet slab caused about 3%.
- Relevance: Any risk layer for Colorado should be weighted toward persistent slab conditions.

**5. Logan, S., and Greene, E. (2016).** The avalanche character frequency of reported avalanche events in Colorado, USA, 2011-2016. *Proceedings ISSW 2016*, Breckenridge.
- URL: https://arc.lib.montana.edu/snow-science/objects/ISSW16_O15.04.pdf
- PDF: `Logan2016_AvalancheCharacterFrequencyColorado.pdf`
- Methods: Automated rule-based classification of recorded avalanches into avalanche character.
- Data: CAIC avalanche observations database (about 2,700 avalanches recorded per year; 8,546 classified).
- Key findings: Storm/wind slab 22% of events, persistent slab 13%, deep persistent 2%, loose wet 11%, wet slab 3% (48% could not be classified). Persistent problems cause about 90% of deaths but only about 15% of events.
- Relevance: Shows how CAIC observations can be classified automatically. It also shows the observations are incomplete and biased in what gets reported.

**6. Konigsberg, J., Logan, S., and Greene, E. (2018).** Release of avalanches on persistent weak layers in relation to loading events in Colorado, USA. *Proceedings ISSW 2018*, Innsbruck.
- URL: https://arc.lib.montana.edu/snow-science/objects/ISSW2018_P10.1.pdf
- PDF: `Konigsberg2018_PersistentWeakLayerLoading.pdf`
- Methods: Related each persistent weak layer avalanche to 24 h snowfall, wind, and multi-day snowfall at nearby automated stations.
- Data: CAIC persistent weak layer avalanches 2011-2018; CAIC/SNOTEL-type automated weather stations.
- Key findings: Two simple predictors, "days since a loading event" and "days without snowfall", describe the distribution of persistent slab releases. Colorado is described as the classic continental case.
- Relevance: These are ready-made features for a daily persistent slab model that can be built from SNOTEL and station data.

**7. Logan, S., and Greene, E. (2018).** Forecast avalanche danger and avalanche accidents in Colorado, USA, winters 2014 to 2018. *Proceedings ISSW 2018*, Innsbruck.
- URL: https://arc.lib.montana.edu/snow-science/objects/ISSW2018_P11.7.pdf
- PDF: `Logan2018_ForecastDangerAccidentsColorado.pdf`
- Methods: Frequency of danger ratings, matched to avalanche involvements.
- Data: CAIC forecasts since NAADS/CMAH adoption (2013-14); CAIC accident records.
- Key findings: Low 17% of days, Moderate 57%, Considerable 19%, High 3%. About 40% of fatal avalanches happened at Considerable. In 1996-2006, half of deaths happened at Moderate.
- Relevance: Gives base rates for danger ratings, needed to calibrate or validate a risk visualization.

**8. Marraccini, B.J., Lazar, B., and Greene, E. (2014).** Climate-scale maps of cold-season precipitation in the mountainous areas of Colorado for operational forecasting applications. *Proceedings ISSW 2014*, Banff.
- URL: https://arc.lib.montana.edu/snow-science/objects/ISSW14_paper_P1.15.pdf
- PDF: `Marraccini2014_ColoradoColdSeasonPrecipMaps.pdf`
- Methods: Added CAIC historical point precipitation (ski areas, highway sites) to PRISM 4 km monthly normals.
- Data: PRISM (1981-2010), CAIC historical Nov to Apr precipitation.
- Key findings: Produced cold-season precipitation mean and variability maps for the Colorado mountains to help define snow and avalanche climate areas.
- Relevance: A direct precedent for combining PRISM with CAIC points. Useful as a gridded Colorado snow climate baseline.

**9. Snook, J., Cooperstein, M., and Greene, E. (2023).** Snowpack modeling efforts at the Colorado Avalanche Information Center. *Proceedings ISSW 2023*, Bend.
- URL: https://arc.lib.montana.edu/snow-science/objects/ISSW2023_O4.03.pdf
- PDF: `Snook2023_CAICSnowpackModeling.pdf`
- Methods: SNOWPACK model driven by WRF forecasts on a 2 km grid over the Colorado mountains, run daily since 2022-23; compared with observations.
- Data: WRF output, CAIC station observations, field profiles.
- Key findings: WRF snow depth was too high, so modeled depth hoar was too weak. Forcing with observed snow depth fixed this. CAIC moved to 103 dynamic forecast polygons in 2022.
- Relevance: CAIC's 103 polygons are the natural spatial units for this project. The paper also warns that NWP snow depth is biased high in Colorado.

### Fatality statistics (US and Colorado)

**10. Birkeland, K.W., Greene, E.M., and Logan, S. (2017).** In response to Avalanche Fatalities in the United States by Jekich et al. *Wilderness and Environmental Medicine*, 28(4), 380-382.
- DOI: https://doi.org/10.1016/j.wem.2017.06.009
- PDF: not downloaded (OpenAlex lists an OA copy at wemjournal.org, but the download failed)
- Methods: Trend analysis of US fatalities, with avalanche center forecast page views as a stand-in for backcountry use.
- Data: CAIC/US accident database; avalanche center web traffic.
- Key findings: Backcountry use rose at least 8-fold since 1995 while deaths stayed flat, so the death rate per user fell sharply.
- Relevance: Any hazard-to-risk step needs an exposure term. Raw fatality counts alone mislead.

**11. Jekich, B.M., Drake, B.D., Nacht, J.Y., Nichols, A., Ginde, A.A., and Davis, C.B. (2016).** Avalanche fatalities in the United States: a change in demographics. *Wilderness and Environmental Medicine*, 27(1), 46-52.
- DOI: https://doi.org/10.1016/j.wem.2015.11.004
- PDF: not downloaded (paywalled)
- Key findings: Reports trends in US avalanche fatality demographics and activity. Findings not checked from the full text.
- Relevance: The paper that item 10 responds to. Read both together.

**12. Logan, S., Greene, E., and Trautman, S. (2024).** Avalanche fatalities in relation to the coverage of recreational avalanche forecasts in the United States. *Proceedings ISSW 2024*, Tromsø.
- URL: https://arc.lib.montana.edu/snow-science/objects/ISSW2024_P1.11.pdf
- PDF: `Logan2024_FatalitiesForecastCoverage.pdf`
- Methods: Classified about 200 fatal accidents (Oct 2014 to Jun 2024) as inside, outside, or not applicable to forecast areas; spatial clustering analysis.
- Data: US accident database; avalanche center forecast zone polygons.
- Key findings: Forecasts cover only 3% of US mountain terrain but contain 77% of deaths. Deaths cluster strongly in space. Deaths outside forecast areas show no trend.
- Relevance: Shows exposure is concentrated in space. Useful for weighting risk maps by human use.

**13. McCammon, I., and McNeil, K. (2024).** Risk management trends in U.S. backcountry avalanche accidents: skiers and snowboarders. *Proceedings ISSW 2024*, Tromsø.
- URL: https://arc.lib.montana.edu/snow-science/objects/ISSW2024_O11.7.pdf
- PDF: `McCammon2024_RiskManagementTrendsUSAccidents.pdf`
- Methods: Five decades of accident records coded against behaviors recommended in eight safety messages.
- Key findings: All the recommended behaviors are linked to fewer deaths. The weak spots are solo travel, terrain traps, use of forecasts, group management, and trauma preparation.
- Relevance: Background on the human side. Terrain traps could be a mapped layer.

**14. Peitzsch, E.H., Boilen, S., Logan, S., Birkeland, K., and Greene, E. (2020).** Research note: How old are the people who die in avalanches? A look into the ages of avalanche victims in the United States (1950-2018). *Journal of Outdoor Recreation and Tourism*, 29, 100255.
- DOI: https://doi.org/10.1016/j.jort.2019.100255
- PDF: not downloaded (accepted manuscript on ScienceDirect only, which blocks automated download)
- Key findings: Median victim age rose from 27 (1950-1989) to 33 (1990-2018).
- Relevance: Demographic context only.

**15. Hatchett, B.J., Burak, S., Rutz, J.J., Oakley, N.S., Bair, E.H., and Kaplan, M.L. (2017).** Avalanche fatalities during atmospheric river events in the western United States. *Journal of Hydrometeorology*, 18(5), 1359-1374.
- DOI: https://doi.org/10.1175/JHM-D-16-0219.1
- PDF: `Hatchett2017_AvalancheFatalitiesAtmosphericRivers.pdf` (NOAA IR copy)
- Methods: Matched fatal avalanches to an AR catalog, reanalysis, and station data; grouped by Mock and Birkeland snow climate.
- Data: US avalanche fatality reports 1998-2014; AR catalog; reanalysis; SNOTEL/stations.
- Key findings: ARs were present during or just before about 31% of western US avalanche deaths (105 incidents, 123 deaths). The share is highest in coastal climates and lower but still present in intermountain and continental climates. Integrated vapor transport (IVT) and the terrain gaps that let moisture move inland are useful forecast signals.
- Relevance: AR/IVT is a candidate predictor for big Colorado loading events. The March 2019 cycle followed warm, wet Pacific storms (see also Konigsberg et al. 2022, *The Avalanche Review*, listed on the CAIC research page, not verified further).

### Tree-ring records and climate drivers

**16. Peitzsch, E.H., Martin, J.T., Greene, E.M., Eckert, N., Favillier, A., Konigsberg, J., Kichas, N., Stahle, D.K., Birkeland, K.W., Elder, K., and Pederson, G.T. (2026).** Changing drivers of regional large magnitude avalanche frequency throughout Colorado, USA. *Natural Hazards and Earth System Sciences*, 26(3), 1059-1074.
- DOI: https://doi.org/10.5194/nhess-26-1059-2026
- PDF: `Peitzsch2026_ColoradoLargeAvalancheFrequency.pdf`
- Methods: Dendrogeomorphology (growth disturbances such as scars, reaction wood, and suppression). A hierarchical Bayesian model (Favillier et al. 2023) builds the regional chronology from paths to counties to sub-regions to the whole state. Climate links tested on monthly gridded variables.
- Data: 1,188 samples from 1,023 trees in 24 paths across Colorado (4,135 growth disturbances, 1698-2020); NClimGrid monthly temperature and precipitation; NRCS SNOTEL and snow course data; USGS monthly water balance model SWE.
- Key findings: 76 avalanche years identified. Regional large-avalanche probability fell from 1900 to 2020 along with snowpack. Before about 1988, big cycles followed big snow years. Since 1988 they come more often in average or low snow years, linked to dry Decembers and wet Marches. The March 2019 cycle was comparable to 1899. Extreme cycles are still possible.
- Relevance: The key paper for Colorado. It supplies return intervals, a long baseline, and the "dry Dec / wet Mar" signal as a candidate seasonal predictor.

**17. Peitzsch, E.H., Greene, E.M., Konigsberg, J., et al. (2023).** Using tree rings to compare Colorado's 2019 avalanche cycle to previous large avalanche cycles. *Proceedings ISSW 2023*, Bend.
- URL: https://arc.lib.montana.edu/snow-science/objects/ISSW2023_O7.01.pdf
- PDF: `Peitzsch2023_Colorado2019CycleTreeRings.pdf`
- Methods/data: Same Colorado dataset as item 16, with a nested sampling design.
- Key findings: The March 2019 cycle produced more than 1,000 avalanches in 2 weeks, nearly 200 of size D4 or larger and at least 3 D5. Avalanches have killed more people in Colorado than any other natural hazard since 1950. 1899 is the closest past analog.
- Relevance: Use as a reference event for validating a risk model.

**18. Peitzsch, E.H., Pederson, G.T., Martin, J.T., et al. (2023).** Big avalanches in a changing climate: using tree-ring derived avalanche chronologies to examine avalanche frequency across multiple climate types. *Proceedings ISSW 2023*, Bend.
- URL: https://arc.lib.montana.edu/snow-science/objects/ISSW2023_O6.01.pdf
- PDF: `Peitzsch2023_BigAvalanchesChangingClimate.pdf`
- Methods: Tree-ring chronologies plus binomial GLMs on climate variables in three snow climates.
- Data: SE Alaska (maritime), NW Montana (intermountain), Colorado (continental).
- Key findings: In Alaska, Feb/Mar precipitation and ONI predict big avalanche years. In Montana, avalanche probability declined about 14% (about 2% per decade) from 1950 to 2017. In Colorado (preliminary), big years are stormy winters with above-average snowpack, with early and late season conditions also mattering.
- Relevance: Lets Colorado be compared directly with the other two snow climates.

**19. Peitzsch, E.H., Pederson, G.T., Birkeland, K.W., Hendrikx, J., and Fagre, D.B. (2021).** Climate drivers of large magnitude snow avalanche years in the U.S. northern Rocky Mountains. *Scientific Reports*, 11, 10032.
- DOI: https://doi.org/10.1038/s41598-021-89547-z
- PDF: `Peitzsch2021_ClimateDriversNorthernRockies.pdf`
- Methods: PCA on climate and snowpack variables plus logistic regression on a tree-ring avalanche chronology.
- Data: 647 trees, 2,134 disturbances, NW Montana 1867-2019; SNOTEL, teleconnections (PDO, PNA, ENSO).
- Key findings: Snowpack (HSmax, SWEmax), PDO, and PNA are the main drivers. Recent big years are tied more to warm temperatures and shallow snowpack. Probability fell about 14% from 1950 to 2017.
- Relevance: A template for modeling climate drivers, with code-ready predictors (SWE max, PDO, PNA).
- Note: the brief cited "Peitzsch et al. 2021 PNAS". No such PNAS paper was found; this Scientific Reports paper is the likely intended one.

**20. Peitzsch, E.H., Hendrikx, J., Stahle, D.K., Pederson, G.T., Birkeland, K.W., and Fagre, D.B. (2021).** A regional spatiotemporal analysis of large magnitude snow avalanches using tree rings. *Natural Hazards and Earth System Sciences*, 21, 533-557.
- DOI: https://doi.org/10.5194/nhess-21-533-2021
- PDF: `Peitzsch2021_RegionalTreeRingAvalanches.pdf`
- Methods: Nested sampling design, a regional avalanche activity index, and subsampling tests.
- Key findings: Median return interval for large avalanches is about 3 years regionally (3 to 8 years by sub-region). Sampling 8 of 12 paths captures up to 83% of the regional record, while one path captures 40% at most.
- Relevance: Method for turning single-path histories into regional frequency. Single-path return periods understate regional activity.

**21. Peitzsch, E., Miller, Z., Simenhois, R., and Greene, E. (2024).** Detecting avalanche path ground cover and vegetation change across multiple scales through time using remote sensing tools. *Proceedings ISSW 2024*, Tromsø.
- URL: https://arc.lib.montana.edu/snow-science/objects/ISSW2024_P4.2.pdf
- PDF: `Peitzsch2024_AvalanchePathVegetationChange.pdf`
- Methods: Lidar, aerial imagery, and random forest vegetation classification; spatial return-period interpolation; before/after change detection in Colorado around the 2019 cycle.
- Key findings: The most frequently hit zones are grass and shrub. Lidar canopy height differs significantly between return-period classes.
- Relevance: A practical way to map path extent and return period from vegetation with terra/sf and 3DEP lidar.

### Climate change impacts

**22. Eckert, N., Corona, C., Giacona, F., Gaume, J., Mayer, S., van Herwijnen, A., Hagenmuller, P., and Stoffel, M. (2024).** Climate change impacts on snow avalanche activity and related risks. *Nature Reviews Earth and Environment*, 5, 369-389.
- DOI: https://doi.org/10.1038/s43017-024-00540-2
- PDF: not downloaded (paywalled per OpenAlex)
- Methods: Review of observed and projected changes.
- Key findings: Less activity at low and mid elevations, more wet and slush avalanches, activity moving to higher elevations, and possible increases at high elevations where snowfall rises. Trends are hard to detect because of data limits and confounding factors. Less activity does not automatically mean less risk.
- Relevance: The framework for any climate scenario discussion.

**23. Ballesteros-Cánovas, J.A., Trappmann, D., Madrigal-González, J., Eckert, N., and Stoffel, M. (2018).** Climate warming enhances snow avalanche risk in the Western Himalayas. *PNAS*, 115(13), 3410-3415.
- DOI: https://doi.org/10.1073/pnas.1716913115
- PDF: not downloaded (open access, but PNAS and PMC blocked automated download; get it from https://pmc.ncbi.nlm.nih.gov/articles/PMC5879669/ in a browser)
- Methods: Tree rings from 144 trees on one slope; GLARMA model.
- Key findings: A 150-year record shows avalanche frequency and runout rising since the 1970s. Dec to Mar air temperature was the only significant driver, through more wet snow avalanches.
- Relevance: A counterexample to "warming means fewer avalanches". Relevant to Colorado spring wet slabs.

**24. Lazar, B., and Williams, M. (2008).** Climate change in western ski areas: potential changes in the timing of wet avalanches and snow quality for the Aspen ski area in the years 2030 and 2100. *Cold Regions Science and Technology*, 51(2-3), 219-228.
- DOI: https://doi.org/10.1016/j.coldregions.2007.03.015
- PDF: not downloaded (paywalled)
- Key findings: Projects an earlier start of wet avalanche conditions at Aspen under warming scenarios. Details not checked from the full text.
- Relevance: One of the few climate projection studies on Colorado avalanches.

### Colorado highway avalanche control (CDOT/CAIC)

**25. Roberts, J., Rikkers, M., and Peterson, N. (2006).** A history of mitigation and operational forecasting on Red Mountain Pass, Colorado. *Proceedings ISSW 2006*, Telluride, 304.
- URL: https://arc.lib.montana.edu/snow-science/item/940
- PDF: `Roberts2006_RedMountainPassMitigation.pdf` (1-page abstract)
- Key findings: History of CDOT/CAIC mitigation and forecasting on US 550 around Silverton, 1956-2006.
- Relevance: Background on the US 550 corridor, a likely focus area for highway risk.

**26. Hamre, D., Greene, E., and Margreth, S. (2016).** Quantifying the effectiveness of active mitigation on transportation corridors. *Proceedings ISSW 2016*, Breckenridge.
- URL: https://arc.lib.montana.edu/snow-science/objects/ISSW16_O19.02.pdf
- PDF: `Hamre2016_ActiveMitigationEffectiveness.pdf`
- Methods: Ratio of avalanches triggered or released during closures to natural avalanches reaching open roads; rounds fired per avalanche.
- Data: Corridor occurrence, closure, and accident data from North America, South America, and Europe.
- Key findings: Gives metrics for how much risk reduction comes from forecasting-only versus explosive-heavy programs.
- Relevance: Metrics that apply to CDOT corridors if closure and control data can be obtained.

**27. Bourjaillat, F., Greene, E., Weldon, T., Mumford, R., and Berthet-Rambaud, P. (2016).** Loveland Pass avalanche mitigation. *Proceedings ISSW 2016*, Breckenridge.
- URL: https://arc.lib.montana.edu/snow-science/objects/ISSW16_P4.51.pdf
- PDF: `Bourjaillat2016_LovelandPassMitigation.pdf`
- Key findings: Risk assessment and mitigation design for more than 30 paths affecting US 6 Loveland Pass and I-70, before the 2015 installations. Loveland Pass is the hazmat route around the Eisenhower Tunnel.
- Relevance: Path inventory and risk framing for the I-70 / US 6 corridor.

**28. Reynolds, R. (2023).** Avalanche mitigation at Lizard Head Pass. *Proceedings ISSW 2023*, Bend.
- URL: https://arc.lib.montana.edu/snow-science/objects/ISSW2023_P3.58.pdf
- PDF: `Reynolds2023_LizardHeadPassMitigation.pdf`
- Key findings: SH 145 has 46 known paths. Mitigation moved from passive methods to helicopter, Avalauncher, and howitzer work, then to RACS in 2020. Uses the Avalanche Hazard Index (AHI) and mitigated AHI.
- Relevance: AHI is the standard way to score highway risk and could be computed for Colorado corridors.

## Data sources

| Name | What it provides | Spatial / temporal coverage | Access | R package |
|---|---|---|---|---|
| CAIC accident database and statistics | US and CO fatality tables; XLSX download of US accident database | US accident reports since 2009; CO since 1950 (sparse to 1860s) | https://avalanche.state.co.us/accidents/statistics-and-reporting , https://avalanche.state.co.us/accidents/colorado | readxl |
| CAIC avalanche observations | Reported avalanches (date, location, size, type, trigger, aspect, elevation) and field reports | Colorado; database since about 2010 (about 2,700 avalanches/yr) | https://avalanche.state.co.us/observations/avalanches (web; no documented public API found) | none |
| CAIC weather stations | Telemetry from CAIC/CDOT/partner stations | Colorado mountains; current and recent | https://avalanche.state.co.us/weather/weather-stations | none |
| avalanche.org public API | Forecast zone polygons with current danger rating (GeoJSON) for all US centers incl. CAIC | US; current day | https://api.avalanche.org/v2/public/products/map-layer/CAIC | sf::st_read on URL |
| NRCS SNOTEL / AWDB | Daily SWE, snow depth, precip, air temp; snow courses | Western US incl. many CO sites; most records since about 1980 | AWDB REST API https://wcc.sc.egov.usda.gov/awdbRestApi/swagger-ui/index.html | snotelr; soilDB (fetchSCAN) |
| PRISM | 4 km (and 800 m) daily/monthly precip, temperature, normals | CONUS; 1895 to present (monthly), 1981 to present (daily) | https://prism.oregonstate.edu/ | prism |
| gridMET | 4 km daily met (precip, tmin/tmax, wind, humidity, SWE not included) | CONUS; 1979 to present | https://www.climatologylab.org/gridmet.html | climateR (GitHub: mikejohnson51/climateR) |
| Daymet | 1 km daily met incl. SWE | North America; 1980 to present | https://daymet.ornl.gov/ | daymetr |
| NClimGrid | 1/24 degree (about 5 km) monthly and daily temperature and precip | CONUS; monthly since 1895, daily since 1951 | https://www.ncei.noaa.gov/products/land-based-station/nclimgrid-daily | terra (NetCDF) |
| SNODAS | 1 km daily modeled SWE, depth, melt | CONUS; Oct 2003 to present | https://nsidc.org/data/g02158 | terra (after untar) |
| HRRR | 3 km hourly NWP analysis and forecasts (snowfall, wind, temp) | CONUS; archive on AWS since 2014 | https://registry.opendata.aws/noaa-hrrr-pds/ (s3://noaa-hrrr-bdp-pds) | terra reads GRIB2 via /vsis3 or /vsicurl; no dedicated CRAN package found |
| Colorado Basin River Forecast Center | Snow and water supply products, basin SWE, forecasts | Upper Colorado basin | https://www.cbrfc.noaa.gov/ | none |
| USGS 3DEP DEM | Elevation for slope, aspect, terrain | CONUS; 10 m and 1 m lidar | via elevatr or USGS National Map | elevatr, terra |
| CDOT avalanche program | Program description; paths monitored (278 of 522 known) | Colorado highways | https://www.codot.gov/travel/winter-driving/avalanche | none (control/closure records likely need a data request) |
| CAIC research list | Index of CAIC-authored papers with PDF links | n/a | https://avalanche.state.co.us/caic-research/papers | n/a |

## Open gaps

- No modern, peer-reviewed Colorado snow climate classification. Mock and Birkeland (2000) is still the reference, and it has not been redone with recent SNOTEL data or under warming.
- Avalanche climatology by persistent weak layer (facet and depth hoar frequency by zone and season) is mostly in ISSW papers, not journals. There is no gridded Colorado product.
- CAIC observations have no documented public API, and the records are biased toward where people go. Natural avalanche activity away from roads and trailheads is under-recorded.
- CDOT control, closure, and AHI data are not public, so highway risk models need a data agreement.
- Climate projections for Colorado avalanches are limited to Lazar and Williams (2008) at Aspen. No downscaled (e.g., CMIP6/LOCA2) projections of wet slab timing or persistent slab conditions statewide.
- Exposure (backcountry use) is only available through proxies such as forecast page views. Strava/OSM heatmaps or trailhead counts have not been tested for Colorado.
- The tree-ring record captures only large (D3 or larger) events in forested runouts. Frequency of small to mid-size events and alpine paths is unknown.
