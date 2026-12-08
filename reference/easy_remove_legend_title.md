# Easily remove legend title Remove the legend title

Easily remove legend title Remove the legend title

## Usage

``` r
easy_remove_legend_title(teach = FALSE)
```

## Arguments

- teach:

  print longer equivalent
  [`ggplot2`](https://ggplot2.tidyverse.org/reference/ggplot2-package.html)
  expression?

## Value

a [`theme`](https://ggplot2.tidyverse.org/reference/theme.html) object

## Examples

``` r
library(ggplot2)
# remove legend title from all aesthetics
ggplot(mtcars, aes(wt, mpg, colour = cyl)) +
  geom_point() + easy_remove_legend_title()
```
