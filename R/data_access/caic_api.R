library(httr2)
library(dplyr)
library(purrr)
library(tidyr)
library(sf)

# CAIC terms of use prohibit robots/data mining of the website. Keep pulls small
# and get written permission from CAIC before harvesting the full archive.

caic_api <- "https://api.avalanche.state.co.us/api/v2"
caic_avid <- "https://avalanche.state.co.us/avid"
caic_ua <- "co_avalanche research (R httr2)"

caic_req <- function(url) {
  request(url) |>
    req_user_agent(caic_ua) |>
    req_throttle(capacity = 1, fill_time_s = 2) |>
    req_retry(max_tries = 3)
}

caic_get_json <- function(url, query = list()) {
  resp <- caic_req(url) |>
    req_url_query(!!!query) |>
    req_perform()
  list(
    body = jsonlite::fromJSON(resp_body_string(resp), flatten = TRUE),
    pages = as.integer(resp_header(resp, "total-pages") %||% 1)
  )
}

collapse_list_cols <- function(df) {
  mutate(df, across(where(is.list), \(x) map_chr(x, \(v) paste(unlist(v), collapse = ";"))))
}

caic_avalanche_obs <- function(start, end, per = 1000, max_pages = 10) {
  query <- list(
    observed_after = format(as.POSIXct(start, tz = "UTC"), "%Y-%m-%dT%H:%M:%SZ"),
    observed_before = format(as.POSIXct(end, tz = "UTC"), "%Y-%m-%dT%H:%M:%SZ"),
    per = per,
    page = 1
  )
  first <- caic_get_json(file.path(caic_api, "avalanche_observations"), query)
  n_pages <- min(first$pages, max_pages)
  if (first$pages > max_pages) warning("Truncated at ", max_pages, " of ", first$pages, " pages")
  rest <- map(seq_len(n_pages)[-1], \(p) {
    query$page <- p
    caic_get_json(file.path(caic_api, "avalanche_observations"), query)$body
  })
  bind_rows(c(list(first$body), rest)) |>
    as_tibble() |>
    select(-starts_with("backcountry_zone."), -starts_with("observation_report."),
           any_of(c("backcountry_zone.slug", "backcountry_zone.title",
                    "observation_report.id", "observation_report.status"))) |>
    collapse_list_cols() |>
    mutate(
      observed_at = as.POSIXct(observed_at, format = "%Y-%m-%dT%H:%M:%OSZ", tz = "UTC"),
      elevation = gsub("&#60;", "<", gsub("&#62;", ">", elevation))
    )
}

caic_zones <- function() {
  caic_get_json(file.path(caic_api, "zones"))$body |> as_tibble()
}

caic_zone_sf <- function(slugs) {
  map(slugs, \(s) {
    caic_req(file.path(caic_api, "zones/map", paste0(s, ".geojson"))) |>
      req_perform() |>
      resp_body_string() |>
      st_read(quiet = TRUE) |>
      mutate(slug = s, .before = 1)
  }) |>
    bind_rows()
}

avid_query <- function(product_type, date) {
  if (is.null(date)) {
    list(productType = product_type, includeExpired = "true")
  } else {
    list(productType = product_type,
         datetime = paste0(format(as.Date(date)), "T21:30:00.000Z"))
  }
}

caic_forecasts <- function(date = NULL) {
  fx <- caic_get_json(file.path(caic_avid, "products/all"),
                      avid_query("avalancheforecast", date))$body
  if (length(fx) == 0) return(tibble())
  danger <- fx |>
    select(id, areaId, issueDateTime, expiryDateTime, dangerRatings.days) |>
    unnest(dangerRatings.days) |>
    rename(valid_date = date)
  problems <- fx |>
    select(id, avalancheProblems.days) |>
    mutate(avalancheProblems.days = map(avalancheProblems.days, \(d) {
      imap(d, \(p, i) if (length(p)) mutate(as_tibble(p), position = i)) |> bind_rows()
    })) |>
    unnest(avalancheProblems.days) |>
    collapse_list_cols()
  list(danger = as_tibble(danger), problems = as_tibble(problems))
}

caic_forecast_areas_sf <- function(date = NULL) {
  resp <- caic_req(file.path(caic_avid, "products/all/area")) |>
    req_url_query(!!!avid_query("avalancheforecast", date)) |>
    req_perform()
  txt <- resp_body_string(resp)
  if (!nzchar(txt)) stop("Empty response: area polygons not served for this date")
  st_read(txt, quiet = TRUE) |>
    rename(areaId = id) |>
    select(areaId)
}

caic_weather_stations <- function() {
  caic_get_json(file.path(caic_api, "weather_stations"), list(per = 1000, page = 1))$body |>
    bind_rows(caic_get_json(file.path(caic_api, "weather_stations"), list(per = 1000, page = 2))$body) |>
    as_tibble() |>
    collapse_list_cols()
}

caic_station_daily <- function(station_id, start, end) {
  caic_get_json(file.path(caic_api, "weather_stations", station_id, "daily_summaries"),
                list(start_date = format(as.Date(start)), end_date = format(as.Date(end))))$body |>
    as_tibble()
}

if (sys.nframe() == 0) {
  obs <- caic_avalanche_obs("2025-01-01", "2025-01-08")
  print(nrow(obs))
  print(count(obs, destructive_size, sort = TRUE))
  print(select(obs, observed_at, backcountry_zone.title, aspect, elevation, type_code,
               primary_trigger, destructive_size, relative_size, latitude, longitude) |> head())

  zones <- caic_zones() |> filter(category == "backcountry", is_leaf)
  zsf <- caic_zone_sf(zones$slug[1:2])
  print(zsf)

  fx <- caic_forecasts()
  print(fx$danger)
  print(head(fx$problems))
  print(caic_forecast_areas_sf())

  fx_hist <- caic_forecasts("2024-01-15")
  print(nrow(fx_hist$danger))

  print(caic_station_daily("CABTP", Sys.Date() - 5, Sys.Date()))
}
