# Easily add legend title(s)

Update the title(s) of the specified aesthetic, or all aesthetics at
once.

## Usage

``` r
easy_add_legend_title(..., teach = FALSE)
```

## Arguments

- ...:

  A list of new name-value pairs. The name should be an aesthetic. If
  only a character value is provided then *all* legend titles will be
  changed to that.

- teach:

  print longer equivalent
  [`ggplot2`](https://ggplot2.tidyverse.org/reference/ggplot2-package.html)
  expression?

## Value

a [`theme`](https://ggplot2.tidyverse.org/reference/theme.html) object

## Author

Jonathan Carroll

## Examples

``` r

library(ggplot2)

# Add legend title to a specific aesthetic
ggplot(mtcars, aes(wt, mpg, colour = cyl, size = hp)) +
  geom_point() + easy_add_legend_title(col = "Number of Cylinders")


# Add legend title to all aesthetics
ggplot(mtcars, aes(wt, mpg, colour = cyl)) +
  geom_point() + easy_add_legend_title("Number of Cylinders")
#> Ignoring unknown labels:
#> • alpha : "Number of Cylinders"
#> • size : "Number of Cylinders"
#> • fill : "Number of Cylinders"
#> • linetype : "Number of Cylinders"
#> • linewidth : "Number of Cylinders"
#> • shape : "Number of Cylinders"
#> • radius : "Number of Cylinders"
#> • weight : "Number of Cylinders"
#> • width : "Number of Cylinders"
```
