# Easily remove axis ticks

easy_remove_axes_ticks removes the ticks of both axes by default, or of
only the x or y axis if "x" or "y" is given to the 'which' argument.
easy_remove_x_axis_ticks and easy_remove_y_axis_ticks remove just the x
or y axis ticks, respectively.

## Usage

``` r
easy_remove_axes_ticks(which = c("both", "x", "y"), teach = FALSE)

easy_remove_x_axis_ticks(teach = FALSE)

easy_remove_y_axis_ticks(teach = FALSE)
```

## Arguments

- which:

  which axis or axes to remove the ticks from, by default "both"

- teach:

  print longer equivalent
  [`ggplot2`](https://ggplot2.tidyverse.org/reference/ggplot2-package.html)
  expression?

## Value

a [`theme`](https://ggplot2.tidyverse.org/reference/theme.html) object
which can be used in
[`ggplot2`](https://ggplot2.tidyverse.org/reference/ggplot2-package.html)
calls

## Examples

``` r
library(ggplot2)
p <- ggplot(mtcars, aes(wt, mpg)) + geom_point() + theme_classic()
p + easy_remove_axes_ticks()

p + easy_remove_x_axis_ticks()

p + easy_remove_axes_ticks("y")

p + easy_remove_y_axis_ticks(teach = TRUE)
#> easy_remove_y_axis_ticks call can be substituted with:
#> theme(axis.ticks.y = element_blank())
```
