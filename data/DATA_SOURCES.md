# Data sources and access guide

Practical access notes for the Colorado avalanche model. Endpoints marked **Tested** were called on 2026-12-10 with a few small requests (curl and/or R). Anything marked **Not tested** is listed from documentation or general knowledge and should be checked before use. Small test responses are in the session scratchpad, not in this repo.

Status key: **Works** = returned data without credentials. **Needs auth** = returned 401 or requires a free account/token. **Blocked** = bot protection (Cloudflare 403). **Not tested**.

R scripts that wrap the working endpoints are in `R/data_access/`:

| Script | Covers | Tested in R |
|---|---|---|
| `caic_api.R` | CAIC avalanche observations, zones (sf), forecasts (danger + problems), forecast polygons (sf), station daily summaries | Yes |
| `avalanche_org.R` | avalanche.org map layer (sf), forecast product list and detail (danger, problems) | Yes |
| `snotel_awdb.R` | NRCS AWDB REST: SNOTEL station list (sf) and daily data | Yes |

Each script runs a small demo when called with `Rscript <file>`; `source()` it to get the functions only.

---

## 1. Avalanche observations

### 1.1 CAIC (Colorado Avalanche Information Center)

**Bottom line.** The CAIC website (Astro + React, rebuilt in 2025/26) is a front end to an undocumented but open JSON API at `https://api.avalanche.state.co.us/api/v2/`. The read endpoints for avalanche observations, field reports, accident reports, zones and weather stations return JSON without login. Forecasts come from a separate AVID service proxied at `https://avalanche.state.co.us/avid/`. No API key, no documented rate limit, no published OpenAPI spec (probed `/api/v2/openapi.json`, `/api-docs`, `/docs`: all 404), but error messages show the server validates against an OpenAPI schema.

**Terms caveat (important).** `https://avalanche.state.co.us/terms-use` says: *"Use of computerized 'robots' or 'data mining' of the information and images presented here is prohibited."* There is no robots.txt on either host. The API is reachable, but harvesting the full archive with a script likely falls under that clause. Use it for small, polite pulls during development and ask CAIC for written permission or a data export before pulling all ~29,000 avalanche records (see section 4). The R script throttles to one request per 2 s.

**Privacy caveat.** Field reports include observer names (`firstname`, `lastname`, `full_name`, `updater`). Do not store or publish these. `caic_avalanche_obs()` drops the nested report/zone objects and keeps only IDs and zone names.

#### Endpoints found (from the site's JS bundles, then tested)

| Endpoint | Status | Returns |
|---|---|---|
| `GET /api/v2/avalanche_observations` | Works | Individual avalanches. 29,451 records total (1951 to present; 402 before July 2010, 5,988 from 2010 to 2016, rest since). |
| `GET /api/v2/avalanche_observations/{id}` | Listed in JS, not tested | Single avalanche |
| `GET /api/v2/observation_reports` | Works | Field reports (41,229 via `/api/v2/reports`) with nested `avalanche_observations`, `snowpack_observations`, `weather_observations`, assets |
| `GET /api/v2/reports` | Works | All report types (observation, incident, accident) |
| `GET /api/v2/accident_reports` | Works | 622 accident reports (nested groups, avalanche and snowpack obs) |
| `GET /api/v2/incident_reports` | Works | 1,210 incident reports |
| `GET /api/v2/statistics/accidents` | Works | Summary counts (caught, buried, injured, killed) 1951 to present |
| `GET /api/v2/zones` | Works | 139 zones: 10 backcountry zones, 3 regions, highway roads and passes, weather zones, US states |
| `GET /api/v2/zones/map/{slug}.geojson` | Works | Zone polygon (GeoJSON MultiPolygon, WGS84) |
| `GET /api/v2/weather_stations?per=1000&page=1..2` | Works | 1,664 stations (SNOTEL, CDOT, RAWS, CAIC, CoCoRaHS, ski areas, METAR...). IDs look like Synoptic/MesoWest station IDs |
| `GET /api/v2/weather_stations/{id}/measurements?measured_after=...` | Works | Hourly obs (temp, RH, wind speed/dir/gust, HS, HN24, SWE, precip, radiation) |
| `GET /api/v2/weather_stations/{id}/daily_summaries?start_date=...&end_date=...` | Works | Daily Tmin/Tmax, HS, SWE, HN24, precip. Returned empty for 2015 at Berthoud Pass, so treat as recent-only |
| `GET /api/v2/weather_stations/{id}/daily_winds` | Listed in JS, not tested | |
| `GET /avid/products/all?productType=avalancheforecast&includeExpired=true` | Works | Current forecasts, one per forecast area (10 today) |
| `GET /avid/products/all?productType=avalancheforecast&datetime=YYYY-MM-DDT21:30:00.000Z` | Works | Forecasts valid on a past date. Returned data for 2022-12-15 onward; empty for 2022-01-15 and earlier. Archive starts with the 2022/23 season |
| `GET /avid/products/all/area?productType=avalancheforecast&includeExpired=true` | Works | Current forecast area polygons (GeoJSON FeatureCollection, `id` = `areaId`) |
| `GET /avid/products/all/area?...&datetime=...` | Partly | Worked for 2025-12-15; returned an empty body for 2024-01-15, 2024-12-15 and 2025-02-15. Historical dynamic polygons are not reliably served |
| `GET /avid/products/all?productType=regionaldiscussion` and `specialproduct` | In JS, not tested | Regional discussions and special products |

Write endpoints (POST/PUT/DELETE) and staff endpoints also exist in the JS. They need a bearer token and are not relevant.

#### Query parameters (verified)

- Paging: `per` (the site itself uses 1000) and `page`. Totals come back in response headers `total-count`, `total-pages`, plus a `link` header.
- Date filter, documented in the server schema: `observed_after` and `observed_before`, ISO 8601 date-time (`2025-01-01T00:00:00Z`). A plain date returns `400 bad_request`.
- Ransack-style filters also work: `r[observed_at_gteq]=2025-01-01`, `r[observed_at_lt]=...`, `r[hw_op_bc_eq]=bc`, sorting with `r[sorts][]=observed_at asc`. Note `lteq` with a bare date stops at 00:00 of that day.
- `hw_op_bc`: 29,098 `bc` (backcountry) and 353 `op` (operations) records. Zero highway (`hw`) records came back, so CDOT highway avalanche records do not appear to be public through this API.

Example requests:

```
https://api.avalanche.state.co.us/api/v2/avalanche_observations?per=1000&page=1&observed_after=2025-01-01T00:00:00Z&observed_before=2025-02-01T00:00:00Z
https://api.avalanche.state.co.us/api/v2/zones/map/northern-san-juan.geojson
https://api.avalanche.state.co.us/api/v2/weather_stations/CABTP/daily_summaries?start_date=2026-12-01
https://avalanche.state.co.us/avid/products/all?productType=avalancheforecast&datetime=2024-01-15T21:30:00.000Z
```

#### Avalanche observation fields (from a live record)

- ID and location: `id`, `observed_at` (UTC), `water_year`, `date_known`, `time_known`, `latitude`, `longitude`, `area`, `landmark`, `path`, `backcountry_zone` (nested: `slug`, `title`), `highway_zone_id`, `observation_report` (nested: `id`, `status`)
- Classification (SWAG codes): `type_code` (SS, HS, L, WL, ...), `problem_type`, `aspect` (N..NW), `elevation` (`<TL`, `TL`, `>TL`, HTML-escaped in the raw JSON), `relative_size` (R1-R5), `destructive_size` (D1-D5 incl. half sizes), `primary_trigger` (N, AS, AR, ...), `secondary_trigger`, `number`, `is_incident`
- Slab and weak layer: `weak_layer`, `weak_layer_grain_type`, `weak_layer_hardness`, `bed_surface`, `slab_hardness`, `crown_average`, `crown_maximum`, `crown_units`
- Path geometry: `angle_average`, `angle_maximum`, `start_zone_elevation`, `start_zone_aspect_start/end`, `track_*`, `debris_toe_elevation`, `run_out_*`, `alpha_angle_*`, `width_average/maximum`, `vertical_average/maximum`, `had_terrain_trap`
- Road effects: `road_effect`, `road_status`, `road_depth`, `road_length`
- Text: `comments`, `comments_caic`, `avalanche_detail.description`

Most detailed fields are null for typical public reports; the reliably filled core is date, lat/lon, zone, aspect, elevation band, type, trigger, D and R size.

Snowpack observations (nested in reports): `observed_at`, `latitude`, `longitude`, `cracking`, `collapsing`, `weak_layers`, `rose`, `comments`. Full pit profiles are not in these objects.

#### Data quality notes

- `observed_at` has some entry errors (a record dated 2028-11-27 sorts first by default).
- Many dates are `date_known = "Estimated"`.
- Records are reported observations, not a census. Observation density follows people (Front Range, Summit County, Vail, Aspen, San Juans), weekends and storm cycles.
- Forecast area polygons are dynamic since 2022/23 (CAIC re-draws areas daily). The 10 static `backcountry` zones from `/api/v2/zones` are the stable spatial unit for joining observations across years.

#### Other CAIC paths

- Avalanche Table and Avalanche Explorer pages (`/observations/avalanches`, `/avalanche-explorer`) are UIs over the same API. No CSV download button was found in the page code.
- Colorado accident reports: same API (`accident_reports`). Historic fatalities page at `/experimental-products/historic-accidents` (not inspected).
- CAIC SNOWPACK model page `/experimental-products/snowpack-model` (not inspected).
- CDOT highway avalanche program records: not in the public API. Needs a request (section 4).

### 1.2 avalanche.org (National Avalanche Center)

`https://api.avalanche.org/` landing page says: *"Please contact avalanche.org / American Avalanche Associate for permission."* The public product endpoints answer without a key. Treat them as permitted for light use and ask before bulk pulls. avalanche.org robots.txt sets `Crawl-delay: 10`.

| Endpoint | Status | Returns |
|---|---|---|
| `GET /v2/public/products/map-layer` | Works | GeoJSON, 92 forecast-zone polygons across US centers with current `danger`, `danger_level`, `travel_advice`, `start_date`, `end_date`, `off_season`, `center_id` |
| `GET /v2/public/products/map-layer/CAIC` | Works | 9 CAIC polygons (current dynamic areas) |
| `GET /v2/public/avalanche-center/CAIC` | Works | Center metadata and zone list (`config.dynamic_zones: true`) |
| `GET /v2/public/products?avalanche_center_id=CAIC&date_start=YYYY-MM-DD&date_end=YYYY-MM-DD` | Works | Product list: `id`, `danger_rating`, `danger_level_text`, `start_date`, `end_date`, `published_time`, `author`, `forecast_zone` |
| `GET /v2/public/product/{id}` | Works | Full product: `danger` (lower/middle/upper by `valid_day`), `forecast_avalanche_problems` (name, rank, likelihood, location aspect-elevation list, size), `bottom_line`, `hazard_discussion`, `forecast_zone` |
| `GET /obs/v1/public/avalanche_observation/list/` | Needs auth (401) | Paged avalanche obs for NAC-platform centers (params seen in widget JS: `date[gte]`, `date[lte]`, `bbox`, `center_id[eq]`, `page`, `page_size`) |
| `POST /obs/v1/public/graphql` (`getAvalancheObservationList`) | Needs auth (401) | Same data via GraphQL. Fields: date, lat/lng, avalancheType, dSize, aspect, elevation, avalancheProblem, trigger, cause, humans caught/buried/killed |

Notes:
- Coverage of `products` depends on the center. CAIC products from 2025-01 had full danger and problems. UAC products return metadata only (UAC hosts its own detail). SNFAC returned full detail for 2024. An SNFAC query for 2018 returned nothing. Check each center's start year before relying on it.
- The observation API serves the NAC-platform centers (NWAC, SNFAC, GNFAC, BTAC, Payette, Flathead, and others). It returned 401 to direct requests; it likely checks the calling site. Ask NAC for access rather than spoofing headers.

### 1.3 Other US continental and intermountain centers

| Source | Status | Notes |
|---|---|---|
| Utah Avalanche Center | Needs auth / Blocked | `utahavalanchecenter.org/forecast/salt-lake/json` returns 401 with a message to request a token at `https://utahavalanchecenter.org/api-access`. The `/avalanches` page returned a Cloudflare 403 to curl. robots.txt `Crawl-delay: 10`. UAC has a long observation record; request a token |
| GNFAC (MT), BTAC (WY), Sawtooth (ID), Flathead, Payette, IPAC | Forecasts: Works via avalanche.org. Observations: Needs auth | All on the NAC platform. Observation widget at `du6amfiq9m9h7.cloudfront.net/public/v2/.../observations.js` calls the 401 endpoints above |
| Taos Avalanche Center (NM) | Forecasts: Works via avalanche.org (center_id `TAC`, 1 polygon in map layer). Observations: not tested | |
| SnowPilot (pit database) | Blocked | `snowpilot.org` returns Cloudflare 403 and its robots.txt disallows training crawlers. Pit query and CAAML export are behind login per site; request research access |
| CDOT highway avalanche records | Manual request | Not in the CAIC public API (zero `hw` records) |
| USFS / Glacier NP (USGS) | Works (ScienceBase) | `Avalanche occurrence records along the Going-to-the-Sun Road, Glacier National Park, Montana (ver. 5.0, March 2026)`, ScienceBase item `5f3d89b082ce8df5b6c73f59` |
| USGS tree-ring avalanche chronologies | Works (ScienceBase search) | `Tree ring dataset for a regional avalanche chronology in Colorado 1319-2022` (item `66296363d34ea70bd5f08234`); also NW Montana 1636-2017 and SE Alaska. Large-magnitude event history, good for return periods |
| Frying Pan avalanche data (Dryad) | Found via Zenodo search | `10.5061/dryad.tb2rbp05h`. Sawatch Range, CO. Includes CAIC field reports and topography for studied avalanche paths (large wood study, 2022) |
| Senator Beck Basin (CSAS) | Found via Zenodo search | Radiation forcing and corrected radiation, WY2005-2023 (`10.5281/zenodo.14675826`, `10.5281/zenodo.14675762`). Snow energy balance, San Juans |

Search APIs used (all Work, no auth): `https://zenodo.org/api/records?q=...`, `https://www.sciencebase.gov/catalog/items?q=...&format=json`, `https://www.envidat.ch/api/action/package_search?q=...`.

### 1.4 Satellite avalanche detection

| Source | Status | Notes |
|---|---|---|
| AvalCD (Zenodo `10.5281/zenodo.15863589`) | Metadata checked | Sentinel-1 bi-temporal change detection inventories for Livigno, Nuuk, Pish, Tromso. Training reference, not Colorado |
| DyNA / RGB-HSV S1 avalanche validation (Zenodo `10.5281/zenodo.21452677`) | Metadata checked | Sentinel-1 avalanche segmentation validation data |
| SLF satellite mapping validation, SPOT6 outlines 2018 and 2019 (EnviDat) | Metadata checked | Labeled avalanche polygons, Switzerland |
| Colorado-specific S1 avalanche catalog | Not found | No public Colorado catalog found. Building one from Sentinel-1 (section 2.5) is a possible project component |

### 1.5 Model training references outside the US

| Source | Status | Notes |
|---|---|---|
| Avalanche Canada forecasts `https://api.avalanche.ca/forecasts/en/products` | Works | Current forecast products JSON |
| Avalanche Canada MIN `https://api.avalanche.ca/min/en/submissions?fromdate=YYYY-MM-DD&todate=YYYY-MM-DD` | Works | Public Mountain Information Network reports with lat/lon, tags, text. Includes usernames; strip them |
| SLF / EnviDat | Works (CKAN API) | 178 avalanche datasets. Most relevant: `snow-avalanche-data-davos` (1999-2019, ODbL), `observational-data-switzerland-2016-2021` (CC-BY-SA), `weather-snowpack-danger_ratings-data` (inputs for Perez-Guillen et al. danger model, WSL policy), `avalanche-prediction-snowpack-simulations` (CC-BY-SA), `data_wet_aval_model`, `re-analysed-regional-avalanche-danger-levels-in-switzerland`, `avalanche-accidents-in-switzerland-since-1970-71` (CC-BY 4.0). Package page: `https://www.envidat.ch/#/metadata/<name>` |

---

## 2. Drivers

### 2.1 Snow and weather stations

| Source | Variables | Resolution / record | Access | Status | R approach |
|---|---|---|---|---|---|
| NRCS SNOTEL via AWDB REST | WTEQ (SWE), SNWD, PREC, TOBS, TMAX, TMIN, TAVG; some sites wind, RH, radiation, soil | Daily and hourly; 118 active CO sites. Example site 335: PREC from 1978-10-01, SNWD from 2002-07-03 | `https://wcc.sc.egov.usda.gov/awdbRestApi/services/v1/stations?stationTriplets=*:CO:SNTL` and `/data?stationTriplets=335:CO:SNTL&elements=WTEQ,SNWD&duration=DAILY&beginDate=...&endDate=...` | Works | `R/data_access/snotel_awdb.R` (httr2). `snotelr` 1.5.2 on CRAN (not installed). `soilDB::fetchSCAN()` (installed, 2.9.2) also reads SNOTEL |
| CAIC weather stations | Hourly and daily temp, RH, wind, HS, HN24, SWE, precip | 1,664 stations incl. CAIC, CDOT, RAWS, ski areas; daily summaries look recent-only | CAIC API (section 1.1) | Works | `caic_station_daily()` in `caic_api.R` |
| Synoptic Data (MesoWest) | All networks incl. CAIC/CDOT, RAWS, ski areas | Sub-hourly, long archive | `https://api.synopticdata.com/v2/...` | Needs auth (401 without token). Free tier requires sign up; academic access by request | httr2 with `token=` |
| CoAgMET | Temp, RH, wind, precip, solar, ET | Daily and hourly, mostly ag/lowland sites | `https://coagmet.colostate.edu/data/daily/den01.json?from=YYYY-MM-DD&to=YYYY-MM-DD` | Works | httr2 + jsonlite. Low value for alpine terrain |

### 2.2 Gridded weather, reanalysis, forecast, snow

| Source | Variables | Resolution / record | Access | Status | R approach |
|---|---|---|---|---|---|
| HRRR | Full NWP: T, RH, wind (10 m and levels), precip, snow, radiation | 3 km, hourly; AWS archive from 2014-07-30 | `https://noaa-hrrr-bdp-pds.s3.amazonaws.com/hrrr.YYYYMMDD/conus/hrrr.tHHz.wrfsfcfFF.grib2` (+ `.idx` for byte-range subsetting) | Works (listing) | `terra::rast()` on `/vsicurl/` GRIB2; use `.idx` + HTTP Range to pull single fields. Python `herbie` is the reference tool |
| NBM (National Blend) | T, wind, precip, snow, probabilistic | 2.5 km, hourly | `https://noaa-nbm-grib2-pds.s3.amazonaws.com/blend.YYYYMMDD/HH/core/` | Works (listing) | Same as HRRR |
| gridMET | Tmin/Tmax, precip, RH, wind speed/dir, SRAD, VPD | ~4 km, daily, 1979 to present | THREDDS `http://thredds.northwestknowledge.net:8080/thredds/catalog/MET/...` | Works (catalog) | `climateR::getGridMET()` (GitHub `mikejohnson51/climateR`, not on CRAN, not installed) or `terra` on OPeNDAP |
| PRISM | ppt, tmin, tmax, tmean, tdmean, vpd | 4 km daily (800 m normals) | `https://services.nacse.org/prism/data/get/us/4km/ppt/YYYYMMDD` | Works (zip) | `prism` 0.3.0 (CRAN, not installed) |
| Daymet V4 R1 | prcp, tmax, tmin, srad, vp, swe, dayl | 1 km, daily, 1980 to prior year | `https://daymet.ornl.gov/single-pixel/api/data?lat=..&lon=..&vars=..&start=..&end=..` | Works (CSV) | `daymetr` 1.7.1 (CRAN, not installed) |
| ERA5 / ERA5-Land | Full reanalysis / land surface incl. snow | 0.25 deg / 0.1 deg, hourly, multi-decade (check start year on CDS) | Copernicus CDS `https://cds.climate.copernicus.eu` | Catalogue Works; downloads Need auth (free CDS account + licence acceptance) | `ecmwfr` 2.0.3 (CRAN, not installed) |
| NLDAS-2 / NLDAS-3 | Forcing (T, q, wind, precip, radiation) | 1/8 deg, hourly, 1979 to present | NASA GES DISC `https://hydro1.gesdisc.eosdis.nasa.gov/data/NLDAS/` | Directory Works; files Need auth (Earthdata login) | `earthdatalogin` 0.0.6 + `terra` |
| Stage IV precip | Radar/gauge QPE | 4 km, hourly/6-hourly, 2002 to present | Recent: NOMADS `pcpanl`. Archive: NCAR GDEX `d507005` | Not tested beyond landing pages. Radar coverage is poor in complex CO terrain | `terra` on GRIB |
| SNODAS | SWE, depth, melt, sublimation, precip | 1 km, daily, 2003 to present | `https://noaadata.apps.nsidc.org/NOAA/G02158/masked/YYYY/MM_Mon/` | Works (directory, no auth) | Download tar, `terra::rast()` on the .dat with header |
| UA SWE (NSIDC-0719 v1) | SWE, snow depth | 4 km, daily, 1981-10-01 to 2023-09-30 | NSIDC via Earthdata (CMR short name `NSIDC-0719`) | Metadata Works; data Need auth (Earthdata) | `earthdatalogin` + `terra` |
| SWANN (UA) | SWE, depth (near real time) | 4 km daily | `https://climate.arizona.edu/data/UA_SWE/` | Landing page Works; data paths not checked | Not tested |
| NOHRSC SNODAS products / archive | Same as SNODAS plus maps | | `https://www.nohrsc.noaa.gov/archived_data/` | Landing page Works | Prefer NSIDC SNODAS above |

### 2.3 Wind

| Source | Notes | Status |
|---|---|---|
| HRRR 10 m and 80 m winds, gusts | Best operational gridded wind at 3 km; use for loading proxies (wind speed x snowfall, direction vs. aspect) | Works (AWS) |
| Station wind | CAIC ridge-top stations (`measurements`: `wind_speed_avg`, `wind_dir_avg`, `wind_speed_gust`) and SNOTEL sites that have wind | Works |
| WindNinja (USFS Missoula Fire Lab) | Downscales HRRR or station wind to ~30-100 m over a DEM. Desktop/CLI tool; run locally on 3DEP DEM tiles. Can initialize from HRRR | Not tested |

### 2.4 Terrain, canopy, infrastructure

| Source | Resolution | Access | Status | R approach |
|---|---|---|---|---|
| USGS 3DEP 1 m lidar DEM | 1 m where lidar exists (most of CO mountains, check per area) | TNM Access API `https://tnmaccess.nationalmap.gov/api/v1/products?datasets=Digital%20Elevation%20Model%20(DEM)%201%20meter&bbox=...` | Works | httr2 to list tiles, `terra::rast("/vsicurl/<url>")` |
| USGS 3DEP 1/3 arc-second (10 m) | ~10 m CONUS | Same API, dataset `National Elevation Dataset (NED) 1/3 arc-second`; also `elevatr::get_elev_raster()` | API Works; elevatr not installed | `elevatr` 0.99.1 (CRAN) |
| Copernicus GLO-30 | 30 m global | `https://copernicus-dem-30m.s3.amazonaws.com/Copernicus_DSM_COG_10_N39_00_W106_00_DEM/...tif` (COG, no auth) | Works (note: full tile is ~39 MB) | `terra::rast("/vsicurl/...")` and crop |
| LANDFIRE (EVT, EVC, EVH, canopy cover/height) | 30 m | LFPS API `https://lfps.usgs.gov/api/products` | Works (product list) | httr2 job submit, or `FedData` 4.3.0 |
| NLCD / USFS tree canopy cover | 30 m, annual | MRLC WCS `https://www.mrlc.gov/geoserver/mrlc_download/wcs` | Works (GetCapabilities) | `terra` via WCS or `FedData::get_nlcd()` |
| USFS NFS trails | Lines | `https://apps.fs.usda.gov/arcx/rest/services/EDW/EDW_TrailNFSPublish_01/MapServer` | Works | `sf::st_read()` on the ArcGIS REST query URL |
| OSM roads, trails, ski areas | Lines/polygons | Overpass API | Not reachable during test (timeout) | `osmdata` 0.4.1 |
| CDOT roads / highway avalanche paths | | `data.cotrip.org` returned 404 at root; CDOT open data not checked further | Not tested | |

### 2.5 Remote sensing

| Source | Use | Access | Status | Notes |
|---|---|---|---|---|
| Sentinel-1 SAR (GRD, RTC) | Avalanche debris detection (backscatter change), wet snow | ASF search `https://api.daac.asf.alaska.edu/services/search/param?platform=S1&bbox=...&start=...&end=...&processingLevel=GRD_HD&output=geojson` (search Works, download needs Earthdata login); Planetary Computer STAC `.../collections/sentinel-1-rtc` (Works; assets need a free SAS token via `rstac::items_sign(sign_planetary_computer())`); Copernicus Data Space STAC `https://stac.dataspace.copernicus.eu/v1/collections/sentinel-1-grd` (Works; downloads need free account); Google Earth Engine `COPERNICUS/S1_GRD` (Not tested; needs GEE account, `rgee` 1.1.8) | Works (search) | S1B failed Dec 2021; S1C launched 2024, so revisit over CO varies by year |
| Sentinel-2 / Landsat | Snow cover, debris in clear scenes | Earth Search STAC `https://earth-search.aws.element84.com/v1/collections/sentinel-2-l2a` (Works, COGs, no auth); Planetary Computer | Works | `rstac` 1.0.1 (not installed), `rsi` 0.3.3, `gdalcubes` 0.7.6 |
| MODIS MOD10A1 v6.1 | Daily snow cover / NDSI, 500 m, 2000-02-24 to present | NASA CMR / NSIDC, Earthdata login | Metadata Works | `earthdatalogin` + `terra`. VIIRS VNP10A1 is the successor (not checked) |
| Airborne Snow Observatory (ASO) | Lidar snow depth and SWE (3 m, 50 m) | NSIDC: `ASO_3M_SD`, `ASO_50M_SD`, `ASO_50M_SWE` (found in CMR); recent CO flights via ASO Inc. | Metadata Works; data Need auth (Earthdata) | Coverage is basin and date specific; check which Colorado basins and dates exist before planning on it |
| NASA SnowEx | Grand Mesa and Senator Beck field and lidar data | NSIDC, e.g. `SNEX20_GM_SWE_SD` | Metadata Works; data Need auth | Good for validation, not training at scale |
| Planet (PlanetScope, SkySat) | 3-5 m optical | Commercial. NASA CSDA program gives US-funded researchers access under a restrictive licence; Education and Research program for academics | Not tested | Licence limits redistribution; do not publish derived imagery without checking terms |

### 2.6 R package status (CRAN, checked 2026-12-10)

| Package | CRAN version | Installed here | Notes |
|---|---|---|---|
| httr2 | 1.3.0 | 1.3.0 | Used by all scripts |
| sf | 1.1-4 | 1.1-3 | |
| terra | 1.9-60 | 1.9-50 | |
| tidyverse | 2.0.0 | 2.0.0 | |
| soilDB | 2.9.4 | 2.9.2 | `fetchSCAN()` reads SNOTEL/SCAN |
| snotelr | 1.5.2 | no | |
| daymetr | 1.7.1 | no | |
| prism | 0.3.0 | no | |
| elevatr | 0.99.1 | no | |
| rstac | 1.0.1 | no | |
| ecmwfr | 2.0.3 | no | |
| earthdatalogin | 0.0.6 | no | Earthdata auth for GDAL/vsicurl |
| FedData | 4.3.0 | no | LANDFIRE, NLCD |
| osmdata | 0.4.1 | no | |
| rgee | 1.1.8 | no | Needs Python + GEE account |
| gdalcubes | 0.7.6 | no | |
| riem | 1.0.0 | no | ASOS/METAR via Iowa Mesonet |
| climateR | not on CRAN | no | GitHub `mikejohnson51/climateR` |
| rnoaa | not on CRAN (archived) | no | Successors: `GSODR` 5.0.1, `worldmet` 1.2.0, `riem`, NOAA APIs via httr2 |

Nothing was installed for this guide.

---

## 3. Recommended stack for model v1

1. **Response (avalanche activity):** CAIC `avalanche_observations`, water years 2011-present, aggregated to zone-day (10 static backcountry zones) or to aspect x elevation band x zone x day. Targets: any natural avalanche, any D2+, count of D2.5+. Treat reporting effort as a covariate (report count per zone-day from `observation_reports`).
2. **Forecast labels (optional second target or benchmark):** CAIC AVID forecasts 2022/23 to present (danger by elevation band, problems, likelihood, size), plus avalanche.org `products` for longer CAIC product history if needed.
3. **Weather and snow drivers:** SNOTEL daily (SWE, HS, precip, temp) via AWDB, and CAIC ridge-top wind stations; gridded gridMET or Daymet for full-zone coverage. Add HRRR (2014+) for wind and hourly precip intensity once the baseline works.
4. **Terrain:** 3DEP 10 m DEM for slope, aspect, elevation bands, curvature; LANDFIRE canopy cover to mask forested terrain; derive potential release areas (slope 30-45 deg, low canopy).
5. **Remote sensing (later):** Sentinel-1 RTC from Planetary Computer for wet-snow and debris detection over CO to fill observation gaps.
6. **Pretraining / comparison:** SLF EnviDat datasets for method checks.

Start with SNOTEL + CAIC observations + 3DEP: all three are scripted and tested here.

---

## 4. Manual requests needed

| Data | Who | Why |
|---|---|---|
| Full CAIC avalanche observation archive (and permission to use the API) | CAIC | Terms of use prohibit robots/data mining; bulk pull needs permission. Also ask for a documented export and data dictionary |
| CDOT highway avalanche records (path, D size, road closure, mitigation) | CAIC Highway program / CDOT | Not in the public API |
| Historical CAIC forecast polygons and pre-2022 forecasts | CAIC | AVID archive returns forecasts from 2022/23 only; historical area polygons are not reliably served |
| NAC observation API (other centers) | avalanche.org / American Avalanche Association | `obs/v1/public` returns 401 |
| UAC API token | Utah Avalanche Center, `https://utahavalanchecenter.org/api-access` | Forecast JSON requires a token |
| SnowPilot pit database | SnowPilot | Site blocks automated access; pit data behind login |
| Synoptic Data token | Synoptic | Free sign-up or academic request |
| Earthdata, Copernicus CDS, CDSE accounts | NASA / ECMWF / ESA | Free, self-service; needed for NLDAS, MODIS, UA SWE, ASO, ERA5, Sentinel downloads |

### Draft email to CAIC

> **To:** CAIC (contact via https://avalanche.state.co.us/contact)
> **Subject:** Data request: avalanche observation archive for research
>
> Hello CAIC team,
>
> My name is [NAME] and I am a [ROLE] at [AFFILIATION]. I am working on a research project modeling avalanche activity in Colorado from weather, snowpack and terrain data, with the goal of [PURPOSE, e.g. a public risk visualization / a peer-reviewed study].
>
> I would like to request:
>
> 1. The avalanche observation archive (all reported avalanches, not only accidents), water years [START]-present, with date, location (lat/lon or path), backcountry zone, aspect, elevation band, type, trigger, D and R size, and number of avalanches per record.
> 2. Highway avalanche records from the CDOT program for the same period, if they can be shared.
> 3. Historical forecast danger ratings and avalanche problems by area, and the forecast area polygons for each day, especially before the 2022/23 season.
> 4. A data dictionary for the fields above.
>
> I noticed the website is backed by a JSON API. Your terms of use prohibit automated data mining, so I would like to ask whether CAIC permits limited programmatic access to the public read endpoints for this project, or whether you prefer to provide an export. I will not collect or publish observer names or other personal information, will credit CAIC in all outputs, and am glad to share results and code with you.
>
> Thank you for your time and for the work you do.
>
> [NAME]
> [AFFILIATION]
> [EMAIL]
