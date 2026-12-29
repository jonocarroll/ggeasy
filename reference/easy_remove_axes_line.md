# Easily remove axis lines

easy_remove_axes_line removes the line of both axes by default, or of
only the x or y axis if "x" or "y" is given to the 'which' argument.
easy_remove_x_axis_line and easy_remove_y_axis_line remove just the x or
y axis line, respectively.

## Usage

``` r
easy_remove_axes_line(which = c("both", "x", "y"), teach = FALSE)

easy_remove_x_axis_line(teach = FALSE)

easy_remove_y_axis_line(teach = FALSE)
```

## Arguments

- which:

  which axis or axes to remove the line from, by default "both"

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
p + easy_remove_axes_line()

p + easy_remove_x_axis_line()

p + easy_remove_axes_line("y")

p + easy_remove_y_axis_line(teach = TRUE)
#> easy_remove_y_axis_line call can be substituted with:
#> theme(axis.line.y = element_blank())
```
