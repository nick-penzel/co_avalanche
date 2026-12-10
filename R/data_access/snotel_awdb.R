library(httr2)
library(dplyr)
library(purrr)
library(tidyr)
library(sf)

awdb_api <- "https://wcc.sc.egov.usda.gov/awdbRestApi/services/v1"

awdb_req <- function(path) {
  request(awdb_api) |>
    req_url_path_append(path) |>
    req_user_agent("co_avalanche research (R httr2)") |>
    req_retry(max_tries = 3)
}

awdb_stations <- function(state = "CO", network = "SNTL") {
  awdb_req("stations") |>
    req_url_query(stationTriplets = paste0("*:", state, ":", network),
                  activeOnly = "true",
                  returnStationElements = "false") |>
    req_perform() |>
    resp_body_string() |>
    jsonlite::fromJSON() |>
    as_tibble() |>
    select(stationTriplet, name, elevation, latitude, longitude, beginDate, huc) |>
    st_as_sf(coords = c("longitude", "latitude"), crs = 4326, remove = FALSE)
}

awdb_daily <- function(triplets, start, end,
                       elements = c("WTEQ", "SNWD", "PREC", "TOBS", "TMAX", "TMIN")) {
  awdb_req("data") |>
    req_url_query(stationTriplets = paste(triplets, collapse = ","),
                  elements = paste(elements, collapse = ","),
                  duration = "DAILY",
                  beginDate = format(as.Date(start)),
                  endDate = format(as.Date(end))) |>
    req_perform() |>
    resp_body_string() |>
    jsonlite::fromJSON(simplifyVector = FALSE) |>
    map(\(st) map(st$data, \(el) {
      tibble(
        stationTriplet = st$stationTriplet,
        element = el$stationElement$elementCode,
        units = el$stationElement$storedUnitCode,
        date = as.Date(map_chr(el$values, "date")),
        value = map_dbl(el$values, \(v) v$value %||% NA_real_)
      )
    })) |>
    list_flatten() |>
    bind_rows()
}

if (sys.nframe() == 0) {
  sites <- awdb_stations("CO")
  print(nrow(sites))
  print(head(sites))

  d <- awdb_daily(c("335:CO:SNTL", "1344:CO:SNTL"), "2025-01-01", "2025-01-07")
  print(pivot_wider(d, id_cols = c(stationTriplet, date), names_from = element, values_from = value))
}
