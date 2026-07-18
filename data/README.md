# Data

The analysis uses the **Home Price Appreciation Index and Months' Remaining Inventory** download published by the [American Enterprise Institute Housing Center](https://www.aei.org/home-price-appreciation-index-and-months-remaining-inventory/).

The CSV is intentionally not committed. Download the current source file, review its accompanying terms and definitions, and either:

- save it as `data/housing.csv`, or
- set `HOUSING_DATA_PATH=/absolute/path/to/file.csv` before rendering.

The report expects at least these columns:

- `metro`
- `price_tier`
- `time_period`
- `hpa_yoy`
- `months_supply`

The upstream dataset may be revised. Record the download date and source filename when reproducing results.

