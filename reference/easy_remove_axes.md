# Easily remove one or more axes

easy_remove_axes by default removes both axes, but can remove only x or
y if "x" or "y" is given to the 'which' argument

## Usage

``` r
easy_remove_axes(
  which = c("both", "x", "y"),
  what = c("ticks", "title", "text", "line"),
  teach = FALSE
)

easy_remove_y_axis(what = c("ticks", "title", "text", "line"), teach = FALSE)

easy_remove_x_axis(what = c("ticks", "title", "text", "line"), teach = FALSE)
```

## Arguments

- which:

  which axis or axes to remove, by default "both"

- what:

  axis components to remove (`"ticks"`, `"title"`, `"text"`, and/or
  `"line"`)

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

easy_remove_x_axis and easy_remove_y_axis remove just the x or y axis,
respectively.

## Author

Alicia Schep

## Examples

``` r

library(ggplot2)
# Remove all axes
ggplot(mtcars, aes(wt, mpg)) +
  geom_point() + theme_classic() + easy_remove_axes()


# remove just x axis
ggplot(mtcars, aes(wt, mpg)) +
  geom_point() + theme_classic() + easy_remove_x_axis()


# can also use:
ggplot(mtcars, aes(wt, mpg)) +
  geom_point() + theme_classic() + easy_remove_axes("x")


# Remove y axis
ggplot(mtcars, aes(wt, mpg)) +
  geom_point() + theme_classic() + easy_remove_y_axis()


# Remove just the ticks
# Remove y axis
ggplot(mtcars, aes(wt, mpg)) +
  geom_point() + theme_classic() + easy_remove_y_axis(what = "ticks")
```
