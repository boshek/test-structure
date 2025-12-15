## Load invisibly all .R files in the R directory
invisible(
  lapply(
    list.files("R", pattern = "\\.R$", full.names = TRUE),
    source
  )
)

## Code for common metrics
division_metric <- calc_division_metric(1)
exponent_metric <- calc_exponent_metric(10)
