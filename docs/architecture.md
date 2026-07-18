# Architecture

## Data flow

1. The analyst downloads the AEI Housing Center CSV outside version control.
2. `Housing Price vs. Supply 2024.Rmd` resolves the path from `HOUSING_DATA_PATH` or `data/housing.csv`.
3. `R/analysis.R` validates the input contract and prepares complete 2024 observations.
4. The report produces descriptive summaries, distribution checks, and a price-appreciation-versus-supply chart.

## Ownership boundaries

- `R/analysis.R` owns deterministic data validation and preparation.
- The R Markdown file owns narrative, exploratory summaries, and visualization.
- `tests/` uses synthetic data and does not require the restricted source file.
- `data/` documents acquisition only; raw data and generated output remain untracked.

This separation keeps machine-specific paths and mutable source data out of the analysis logic.

