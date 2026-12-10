library(httr2)
library(dplyr)
library(purrr)
library(tidyr)
library(sf)

# api.avalanche.org landing page asks users to contact avalanche.org / the
# American Avalanche Association for permission. Keep requests light.

nac_api <- "https://api.avalanche.org/v2/public"

nac_req <- function(path) {
  request(nac_api) |>
    req_url_path_append(path) |>
    req_user_agent("co_avalanche research (R httr2)") |>
    req_throttle(capacity = 1, fill_time_s = 2) |>
    req_retry(max_tries = 3)
}

nac_map_layer <- function(center = NULL) {
  path <- if (is.null(center)) "products/map-layer" else paste0("products/map-layer/", center)
  nac_req(path) |>
    req_perform() |>
    resp_body_string() |>
    st_read(quiet = TRUE) |>
    select(-any_of("warning"))
}

nac_products <- function(center, start, end) {
  nac_req("products") |>
    req_url_query(avalanche_center_id = center,
                  date_start = format(as.Date(start)),
                  date_end = format(as.Date(end))) |>
    req_perform() |>
    resp_body_string() |>
    jsonlite::fromJSON(flatten = TRUE) |>
    as_tibble() |>
    mutate(forecast_zone = map_chr(forecast_zone, \(z) paste(unique(z$name), collapse = ";"))) |>
    select(id, product_type, danger_rating, danger_level_text, start_date, end_date,
           published_time, forecast_zone)
}

nac_product <- function(id) {
  p <- nac_req(paste0("product/", id)) |>
    req_perform() |>
    resp_body_string() |>
    jsonlite::fromJSON(flatten = TRUE)
  danger <- as_tibble(p$danger) |> mutate(product_id = !!id, .before = 1)
  problems <- if (length(p$forecast_avalanche_problems)) {
    as_tibble(p$forecast_avalanche_problems) |>
      transmute(product_id = !!id, rank, name, likelihood,
                location = map_chr(location, \(x) paste(x, collapse = ";")),
                size = map_chr(size, \(x) paste(x, collapse = "-")))
  } else {
    tibble()
  }
  list(danger = danger, problems = problems,
       zones = p$forecast_zone$name, published = p$published_time)
}

if (sys.nframe() == 0) {
  caic_now <- nac_map_layer("CAIC")
  print(select(caic_now, center_id, danger, danger_level, start_date, end_date))

  prods <- nac_products("CAIC", "2025-01-10", "2025-01-11")
  print(prods)

  detail <- nac_product(prods$id[1])
  print(detail$danger)
  print(detail$problems)
  print(detail$zones)
}
