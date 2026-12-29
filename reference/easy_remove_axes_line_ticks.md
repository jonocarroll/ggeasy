# Easily remove axis lines and ticks

easy_remove_axes_line_ticks removes the axis line and the axis ticks. By
default it does so for both axes, but it can remove them from only the x
or y axis if "x" or "y" is given to the 'which' argument.
easy_remove_x_axis_line_ticks and easy_remove_y_axis_line_ticks remove
the line and ticks of just the x or y axis, respectively.

## Usage

``` r
easy_remove_axes_line_ticks(which = c("both", "x", "y"), teach = FALSE)

easy_remove_x_axis_line_ticks(teach = FALSE)

easy_remove_y_axis_line_ticks(teach = FALSE)
```

## Arguments

- which:

  which axis or axes to remove the line and ticks from, by default
  "both"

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
p + easy_remove_axes_line_ticks()

p + easy_remove_x_axis_line_ticks()

p + easy_remove_axes_line_ticks("y")

p + easy_remove_y_axis_line_ticks(teach = TRUE)
#> easy_remove_y_axis_line_ticks call can be substituted with:
#> theme(axis.line.y = element_blank(), axis.ticks.y = element_blank())
```
