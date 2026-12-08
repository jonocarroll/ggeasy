# Easily remove axis titles

easy_remove_axes_title removes the title of both axes by default, or of
only the x or y axis if "x" or "y" is given to the 'which' argument.
easy_remove_x_axis_title and easy_remove_y_axis_title remove just the x
or y axis title, respectively.

## Usage

``` r
easy_remove_axes_title(which = c("both", "x", "y"), teach = FALSE)

easy_remove_x_axis_title(teach = FALSE)

easy_remove_y_axis_title(teach = FALSE)
```

## Arguments

- which:

  which axis or axes to remove the title from, by default "both"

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
p <- ggplot(mtcars, aes(wt, mpg)) + geom_point()
p + easy_remove_axes_title()

p + easy_remove_x_axis_title()

p + easy_remove_axes_title("y")

p + easy_remove_y_axis_title(teach = TRUE)
#> easy_remove_y_axis_title call can be substituted with:
#> theme(axis.title.y = element_blank())
```
