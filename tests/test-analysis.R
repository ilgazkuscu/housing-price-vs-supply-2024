source("R/analysis.R")

fixture <- data.frame(
  metro = c("Washington", "Boston", "Chicago", "Seattle"),
  price_tier = c("Low", "High", "Low-Medium", "High"),
  time_period = c("2024-01", "2024-02", "2023-12", "2024-03"),
  hpa_yoy = c(4.2, 3.1, 2.0, NA),
  months_supply = c(2.1, 3.4, 4.0, 2.8)
)

prepared <- prepare_housing_2024(fixture)
stopifnot(nrow(prepared) == 2)
stopifnot(all(grepl("^2024", prepared$time_period)))
stopifnot(is.factor(prepared$metro))
stopifnot(is.factor(prepared$price_tier))

invalid <- fixture[, setdiff(names(fixture), "months_supply")]
error <- tryCatch(
  {
    validate_housing_data(invalid)
    NULL
  },
  error = identity
)
stopifnot(inherits(error, "error"))

message("Housing analysis tests passed")

