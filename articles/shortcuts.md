# \`ggplot2\` Shortcuts

This package allows easy access to some common `ggplot2` tasks.

``` r

library(ggplot2)
library(patchwork)
library(labelled)
library(ggeasy)
```

## Rotate Plot Labels

Rotating the `x` axis labels is a very frequently looked up task, and we
can make it easier. If we create a simple `ggplot2` plot

``` r

p <- ggplot(mtcars, aes(hp, mpg)) + geom_point()
```

then by default, this looks like

``` r

p + labs(title = "ggplot2 default")
```

![](shortcuts_files/figure-html/unnamed-chunk-3-1.png)

We can perform various rotations though

``` r

p1 <- p + 
    easy_rotate_x_labels() + 
    labs(title = "default rotation")
p2 <- p + 
    easy_rotate_x_labels(angle = 45, side = "right") + 
    labs(title = "angle = 45")
p3 <- p + 
    easy_rotate_x_labels("startattop") + 
    labs(title = "text starts at top")
p4 <- p + 
    easy_rotate_x_labels("startatbottom") + 
    labs(title = "text starts at bottom")

(p1 + p2) / (p3 + p4)
```

![](shortcuts_files/figure-html/unnamed-chunk-4-1.png)

## Remove Ticks, Lines, Text

Removing the axis lines, ticks, labels (or combinations of these) is
made easier with `easy_remove_*` functions.

``` r

p1 <- p + theme_classic() + easy_remove_x_axis_line() + 
    labs(title = "remove x line")

p2 <- p + theme_classic() + easy_remove_x_axis_ticks() + 
    labs(title = "remove x ticks")

p3 <- p + theme_classic() + easy_remove_x_axis_line_ticks() + 
    labs(title = "remove x line and ticks")

p4 <- p + theme_classic() + easy_remove_x_axis_text() + 
    labs(title = "remove x text")

(p1 + p2) / (p3 + p4)
```

![](shortcuts_files/figure-html/unnamed-chunk-5-1.png)

These can also be individually specified for one or both axes via
`which` `what` arguments

``` r

p + theme_classic() + easy_remove_axes(which = "y", what = c("line", "ticks"))
```

![](shortcuts_files/figure-html/unnamed-chunk-6-1.png)

As an alternative to removal, the ticks and line can be set to
transparent, preserving the spacing allocated to the axis ticks.

``` r

p1 <- p + theme_classic() + easy_remove_x_axis_ticks() + 
    labs(title = "remove x ticks")

p2 <- p + theme_classic() + easy_transparent_x_axis_ticks() + 
    labs(title = "transparent x ticks")

p3 <- p + theme_classic() + easy_remove_x_axis_line_ticks() + 
    labs(title = "remove x ticks and line")

p4 <- p + theme_classic() + easy_transparent_x_axis_line_ticks() + 
    labs(title = "transparent x ticks and line")

(p1 + p2) / (p3 + p4)
```

![](shortcuts_files/figure-html/unnamed-chunk-7-1.png)

## Remove Legends

Removing legends is made easier by the `easy_remove_legend` function.
When called without arguments, all legends are removed (equivalent to
`theme(legend.position = "none")`). Alternatively, the names of
aesthetics for which legends should be removed can be passed.

``` r

p <- ggplot(mtcars, aes(wt, mpg, colour = cyl, size = hp)) +
    geom_point()

p1 <- p + 
    labs(title = "With all legends")
p2 <- p + 
    easy_remove_legend() + 
    labs(title = "Remove all legends")
p3 <- p + 
    easy_remove_legend(size) + 
    labs(title = "Remove size legend")
p4 <- p + 
    easy_remove_legend(size, color) + 
    labs(title = "Remove both legends specifically")

(p1 + p2) / (p3 + p4)
```

![](shortcuts_files/figure-html/unnamed-chunk-8-1.png)

## Remove Grid Lines

Grid lines can be completely removed, or removed in only one direction

``` r

p <- ggplot(mtcars, aes(hp, mpg)) + geom_point()

p1 <- p + easy_remove_gridlines() + 
  labs(title = "Remove all gridlines")

p2 <- p + easy_remove_gridlines(major = FALSE) +
  labs(title = "Remove minor gridlines")

p3 <- p + easy_remove_gridlines(minor = FALSE) +
  labs(title = "Remove minor gridlines")

p4 <- p + easy_remove_x_gridlines() + 
  labs(title = "Remove x gridlines")
# or
# p + easy_remove_gridlines(axis = "x")

# p + easy_remove_y_gridlines()

(p1 + p2) / (p3 + p4)
```

![](shortcuts_files/figure-html/unnamed-chunk-9-1.png)

## Plot Labels

Changing plot labels to a specified string isn’t particularly difficult
(`labs(x = "my label")`) but wouldn’t it be even nicer if you could just
add labels to your `data.frame` columns (e.g. using
`labelled::var_labels()`) and have these reflected in your plot.
~~[`easy_labs()`](https://jonocarroll.github.io/ggeasy/reference/easy_labs.md)
makes this possible.~~ This behaviour is native in (the development
version of) ggplot2, and likely 3.5.3.

``` r

## create a copy of the iris data
iris_labs <- iris

## add labels to the columns
lbl <- c('Sepal Length', 'Sepal Width', 'Petal Length', 'Petal Width', 'Flower\nSpecies')
var_label(iris_labs) <- split(lbl, names(iris_labs))
```

These are visible if you use `View(iris_labs)` in RStudio

![](View_iris_labs.png)

``` r

ggplot(iris_labs, aes(x = Sepal.Length, y = Sepal.Width)) +
  geom_line(aes(colour = Species))
```

![](shortcuts_files/figure-html/unnamed-chunk-11-1.png)
