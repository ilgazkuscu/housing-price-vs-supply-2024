required_columns <- c(
  "metro",
  "price_tier",
  "time_period",
  "hpa_yoy",
  "months_supply"
)

validate_housing_data <- function(housing) {
  missing_columns <- setdiff(required_columns, names(housing))
  if (length(missing_columns) > 0) {
    stop(
      sprintf("Missing required columns: %s", paste(missing_columns, collapse = ", ")),
      call. = FALSE
    )
  }
  invisible(housing)
}

prepare_housing_2024 <- function(housing) {
  validate_housing_data(housing)

  selected <- grepl("^2024", as.character(housing$time_period))
  prepared <- housing[selected, , drop = FALSE]
  prepared <- prepared[complete.cases(prepared[, required_columns]), , drop = FALSE]
  prepared$metro <- as.factor(prepared$metro)
  prepared$price_tier <- as.factor(prepared$price_tier)
  prepared
}

