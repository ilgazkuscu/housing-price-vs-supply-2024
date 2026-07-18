# U.S. Housing Supply and Price Analysis

An R Markdown analysis of the relationship between months of housing supply and year-over-year home-price appreciation in 2024. The project uses the American Enterprise Institute Housing Center's Home Price Appreciation Index and Months' Remaining Inventory dataset.

## Repository map

```text
Housing Price vs. Supply 2024.Rmd  Analysis narrative and charts
R/analysis.R                       Input validation and cleaning logic
tests/test-analysis.R              Synthetic-data smoke tests
data/README.md                     Dataset provenance and setup
docs/architecture.md               Data flow and ownership boundaries
```

## Reproduce

1. Install R 4.3 or newer.
2. Install `dplyr`, `ggplot2`, `knitr`, and `rmarkdown`.
3. Download the source CSV as described in `data/README.md`.
4. Set `HOUSING_DATA_PATH` or save the file as `data/housing.csv`.
5. Render the report:

```r
rmarkdown::render("Housing Price vs. Supply 2024.Rmd")
```

Run the dependency-light transformation test with:

```bash
Rscript tests/test-analysis.R
```

## Scope and limitations

- The report is an observational cross-sectional exploration, not a causal estimate.
- It filters records whose `time_period` begins with `2024` and removes incomplete rows used by the analysis.
- Metro and price-tier observations may not be statistically independent.
- Source data is not committed because redistribution terms and future revisions should be checked at download time.

