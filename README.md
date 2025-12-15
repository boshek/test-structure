# Centralized Function Loading Pattern

This repo demonstrates a pattern for organizing shared R code in collaborative projects.

## Structure

- **`R/`** - Reusable function definitions
- **`metric-calc.R`** - Central loader that sources all `R/` functions and pre-calculates common metrics
- **`person_*_script/`** - Individual user scripts

## Usage

Each user script simply sources the central loader:

```r
library(here)
source(here("metric-calc.R"))

# Now all functions and metrics are available
division_metric
exponent_metric
```

## Benefits

- No code duplication across user scripts
- Single source of truth for shared functions
- Pre-computed common metrics available to all
- Easy collaboration without conflicts
