# Easily remove axis text

easy_remove_axes_text removes the text (tick labels) of both axes by
default, or of only the x or y axis if "x" or "y" is given to the
'which' argument. easy_remove_x_axis_text and easy_remove_y_axis_text
remove just the x or y axis text, respectively.

## Usage

``` r
easy_remove_axes_text(which = c("both", "x", "y"), teach = FALSE)

easy_remove_x_axis_text(teach = FALSE)

easy_remove_y_axis_text(teach = FALSE)
```

## Arguments

- which:

  which axis or axes to remove the text from, by default "both"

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
p + easy_remove_axes_text()

p + easy_remove_x_axis_text()

p + easy_remove_axes_text("y")

p + easy_remove_y_axis_text(teach = TRUE)
#> easy_remove_y_axis_text call can be substituted with:
#> theme(axis.text.y = element_blank())
```
