# Easily make axis lines and ticks transparent

easy_transparent_axes_line_ticks makes the axis line and the axis ticks
transparent. By default it does so for both axes, but it can do so for
only the x or y axis if "x" or "y" is given to the 'which' argument.
easy_transparent_x_axis_line_ticks and
easy_transparent_y_axis_line_ticks make the line and ticks of just the x
or y axis transparent, respectively.

## Usage

``` r
easy_transparent_axes_line_ticks(which = c("both", "x", "y"), teach = FALSE)

easy_transparent_x_axis_line_ticks(teach = FALSE)

easy_transparent_y_axis_line_ticks(teach = FALSE)
```

## Arguments

- which:

  which axis or axes to make the line and ticks transparent on, by
  default "both"

- teach:

  print longer equivalent
  [`ggplot2`](https://ggplot2.tidyverse.org/reference/ggplot2-package.html)
  expression?

## Value

a [`theme`](https://ggplot2.tidyverse.org/reference/theme.html) object
which can be used in
[`ggplot2`](https://ggplot2.tidyverse.org/reference/ggplot2-package.html)
calls

## Details

Unlike
[`easy_remove_axes_line_ticks()`](https://jonocarroll.github.io/ggeasy/reference/easy_remove_axes_line_ticks.md),
the line and ticks are still drawn, just not visible, so the space they
take up is kept.

## Examples

``` r
library(ggplot2)
p <- ggplot(mtcars, aes(wt, mpg)) + geom_point() + theme_classic()
p + easy_transparent_axes_line_ticks()

p + easy_transparent_x_axis_line_ticks()

p + easy_transparent_axes_line_ticks("y")

p + easy_transparent_y_axis_line_ticks(teach = TRUE)
#> easy_transparent_y_axis_line_ticks call can be substituted with:
#> theme(axis.line.y = element_line(colour = "transparent"), axis.ticks.y =
#>   element_line(colour = "transparent"))
```
