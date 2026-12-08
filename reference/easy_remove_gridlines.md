# Easily remove gridlines

Easily remove any gridlines from a `ggplot`.

## Usage

``` r
easy_remove_gridlines(
  axis = c("both", "x", "y"),
  minor = TRUE,
  major = TRUE,
  teach = FALSE
)

easy_remove_x_gridlines(minor = TRUE, major = TRUE, teach = FALSE)

easy_remove_y_gridlines(minor = TRUE, major = TRUE, teach = FALSE)
```

## Arguments

- axis:

  From which axis should grid lines be removed? By default `"both"`.

- minor:

  Should minor grid lines be removed? By default `TRUE`.

- major:

  Should major grid lines be removed? By default `TRUE`.

- teach:

  Should the equivalent `ggplot2` expression be printed? By default
  `FALSE`.

## Value

a [`theme`](https://ggplot2.tidyverse.org/reference/theme.html) object
which can be used in
[`ggplot2`](https://ggplot2.tidyverse.org/reference/ggplot2-package.html)
calls

## Author

Thomas Neitmann

## Examples

``` r
library(ggplot2)
p <- ggplot(mtcars, aes(hp, mpg)) +
  geom_point()

# remove all grid lines at once
p + easy_remove_gridlines()


# remove all minor grid lines
p + easy_remove_gridlines(major = FALSE)


# remove all major grid lines
p + easy_remove_gridlines(minor = FALSE)


# remove x gridlines
p + easy_remove_x_gridlines()

# or
p + easy_remove_gridlines(axis = "x")


# remove y gridlines
p + easy_remove_y_gridlines()

```
