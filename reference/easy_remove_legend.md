# Easily remove legend(s)

With no argument, will remove all legends. Provide the name(s) of
specific aesthetic to remove only certain legends.

## Usage

``` r
easy_remove_legend(..., teach = FALSE)
```

## Arguments

- ...:

  optional name(s) specific aesthetics for which to remove the legend

- teach:

  print longer equivalent
  [`ggplot2`](https://ggplot2.tidyverse.org/reference/ggplot2-package.html)
  expression?

## Value

either a [`theme`](https://ggplot2.tidyverse.org/reference/theme.html)
object or a
[`guides`](https://ggplot2.tidyverse.org/reference/guides.html)object,
both of which can be used in
[`ggplot2`](https://ggplot2.tidyverse.org/reference/ggplot2-package.html)
calls

## Author

Alicia Schep

## Examples

``` r

library(ggplot2)

# Remove all legends
ggplot(mtcars, aes(wt, mpg, colour = cyl, size = hp)) +
  geom_point() + easy_remove_legend()


# remove just size legend
ggplot(mtcars, aes(wt, mpg, colour = cyl, size = hp)) +
  geom_point() + easy_remove_legend("size")


# can also use:
ggplot(mtcars, aes(wt, mpg, colour = cyl, size = hp)) +
  geom_point() + easy_remove_legend(size)


# Remove more than one
ggplot(mtcars, aes(wt, mpg, colour = cyl, size = hp)) +
  geom_point() + easy_remove_legend(size, color)
```
