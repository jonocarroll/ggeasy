#' Easily remove one or more axes
#'
#' easy_remove_axes by default removes both axes, but can remove only x or y
#' if "x" or "y" is given to the 'which' argument
#'
#' easy_remove_x_axis and easy_remove_y_axis remove just the x or y axis,
#' respectively.
#'
#' @md
#' @param which which axis or axes to remove, by default "both"
#' @param what axis components to remove
#' (`"ticks"`, `"title"`, `"text"`, and/or `"line"`)
#' @param teach print longer equivalent \code{\link[ggplot2]{ggplot2}}
#' expression?
#'
#' @return  a \code{\link[ggplot2]{theme}} object  which can be used in
#' \code{\link[ggplot2]{ggplot2}} calls
#' @export
#' @author Alicia Schep
#'
#' @examples
#'
#' library(ggplot2)
#' # Remove all axes
#' ggplot(mtcars, aes(wt, mpg)) +
#'   geom_point() + theme_classic() + easy_remove_axes()
#'
#' # remove just x axis
#' ggplot(mtcars, aes(wt, mpg)) +
#'   geom_point() + theme_classic() + easy_remove_x_axis()
#'
#' # can also use:
#' ggplot(mtcars, aes(wt, mpg)) +
#'   geom_point() + theme_classic() + easy_remove_axes("x")
#'
#' # Remove y axis
#' ggplot(mtcars, aes(wt, mpg)) +
#'   geom_point() + theme_classic() + easy_remove_y_axis()
#'
#' # Remove just the ticks
#' # Remove y axis
#' ggplot(mtcars, aes(wt, mpg)) +
#'   geom_point() + theme_classic() + easy_remove_y_axis(what = "ticks")
easy_remove_axes <- function(
    which = c("both", "x", "y"),
    what = c("ticks", "title", "text", "line"),
    teach = FALSE
) {
  which <- match.arg(which)
  what <- match.arg(what, several.ok = TRUE)
  
  fun_name <- paste0(
    "easy_remove_",
    ifelse(which == "both", "_axes", paste0(which, "_axis"))
  )
  axis_suffix <- if (which == "both") "" else paste0(".", which)
  
  blanks <- lapply(what, function(x) ggplot2::element_blank())
  names(blanks) <- paste0("axis.", what, axis_suffix)
  
  if (teach) {
    blank_strings <- lapply(what, function(x) " = element_blank()")
    args <- paste0(names(blanks), blank_strings, collapse = ", ")
    message(paste0(fun_name, " call can be substituted with:"))
    message(strwrap(
      paste0("theme(", args, ")"),
      width = 80,
      exdent = 2,
      prefix = "\n",
      initial = ""
    ))
  }
  
  do.call(ggplot2::theme, blanks)
}

#' @export
#' @rdname easy_remove_axes
easy_remove_y_axis <- function(
    what = c("ticks", "title", "text", "line"),
    teach = FALSE
) {
  easy_remove_axes("y", what = what, teach = teach)
}

#' @export
#' @rdname easy_remove_axes
easy_remove_x_axis <- function(
    what = c("ticks", "title", "text", "line"),
    teach = FALSE
) {
  easy_remove_axes("x", what = what, teach = teach)
}

# Helpers to remove individual axis components in ggplot2 -----------------

#' Internal: build a theme that blanks axis components
#'
#' @param what axis components to blank
#' (`"line"`, `"ticks"`, `"text"`, and/or `"title"`)
#' @param which `"both"`, `"x"` or `"y"`
#' @param fun_name name of the user-facing function, for the teach message
#' @param teach print equivalent ggplot2 expression?
#'
#' @return a \code{\link[ggplot2]{theme}} object
#' @keywords internal
#' @noRd
remove_axis_components <- function(what, which, fun_name, teach = FALSE) {
  axis_suffix <- if (which == "both") "" else paste0(".", which)
  
  blanks <- lapply(what, function(x) ggplot2::element_blank())
  names(blanks) <- paste0("axis.", what, axis_suffix)
  
  if (teach) {
    blank_strings <- lapply(what, function(x) " = element_blank()")
    args <- paste0(names(blanks), blank_strings, collapse = ", ")
    message(paste0(fun_name, " call can be substituted with:"))
    message(strwrap(
      paste0("theme(", args, ")"),
      width = 80,
      exdent = 2,
      prefix = "\n",
      initial = ""
    ))
  }
  
  do.call(ggplot2::theme, blanks)
}

# Internal: name of the function the user called
remove_fun_name <- function(base, which) {
  if (which == "both") {
    paste0("easy_remove_axes_", base)
  } else {
    paste0("easy_remove_", which, "_axis_", base)
  }
}

# Axis line ---------------------------------------------------------------

#' Easily remove axis lines
#'
#' easy_remove_axes_line removes the line of both axes by default, or of only
#' the x or y axis if "x" or "y" is given to the 'which' argument.
#' easy_remove_x_axis_line and easy_remove_y_axis_line remove just the x or y
#' axis line, respectively.
#'
#' @md
#' @param which which axis or axes to remove the line from, by default "both"
#' @param teach print longer equivalent \code{\link[ggplot2]{ggplot2}}
#' expression?
#'
#' @return  a \code{\link[ggplot2]{theme}} object  which can be used in
#' \code{\link[ggplot2]{ggplot2}} calls
#' @export
#'
#' @examples
#' library(ggplot2)
#' p <- ggplot(mtcars, aes(wt, mpg)) + geom_point() + theme_classic()
#' p + easy_remove_axes_line()
#' p + easy_remove_x_axis_line()
#' p + easy_remove_axes_line("y")
#' p + easy_remove_y_axis_line(teach = TRUE)
easy_remove_axes_line <- function(which = c("both", "x", "y"), teach = FALSE) {
  which <- match.arg(which)
  remove_axis_components(
    "line", which, remove_fun_name("line", which), teach
  )
}

#' @export
#' @rdname easy_remove_axes_line
easy_remove_x_axis_line <- function(teach = FALSE) {
  easy_remove_axes_line("x", teach = teach)
}

#' @export
#' @rdname easy_remove_axes_line
easy_remove_y_axis_line <- function(teach = FALSE) {
  easy_remove_axes_line("y", teach = teach)
}

# Axis ticks --------------------------------------------------------------

#' Easily remove axis ticks
#'
#' easy_remove_axes_ticks removes the ticks of both axes by default, or of only
#' the x or y axis if "x" or "y" is given to the 'which' argument.
#' easy_remove_x_axis_ticks and easy_remove_y_axis_ticks remove just the x or
#' y axis ticks, respectively.
#'
#' @md
#' @param which which axis or axes to remove the ticks from, by default "both"
#' @param teach print longer equivalent \code{\link[ggplot2]{ggplot2}}
#' expression?
#'
#' @return  a \code{\link[ggplot2]{theme}} object  which can be used in
#' \code{\link[ggplot2]{ggplot2}} calls
#' @export
#'
#' @examples
#' library(ggplot2)
#' p <- ggplot(mtcars, aes(wt, mpg)) + geom_point() + theme_classic()
#' p + easy_remove_axes_ticks()
#' p + easy_remove_x_axis_ticks()
#' p + easy_remove_axes_ticks("y")
#' p + easy_remove_y_axis_ticks(teach = TRUE)
easy_remove_axes_ticks <- function(which = c("both", "x", "y"), teach = FALSE) {
  which <- match.arg(which)
  remove_axis_components(
    "ticks", which, remove_fun_name("ticks", which), teach
  )
}

#' @export
#' @rdname easy_remove_axes_ticks
easy_remove_x_axis_ticks <- function(teach = FALSE) {
  easy_remove_axes_ticks("x", teach = teach)
}

#' @export
#' @rdname easy_remove_axes_ticks
easy_remove_y_axis_ticks <- function(teach = FALSE) {
  easy_remove_axes_ticks("y", teach = teach)
}

# Axis text ---------------------------------------------------------------

#' Easily remove axis text
#'
#' easy_remove_axes_text removes the text (tick labels) of both axes by
#' default, or of only the x or y axis if "x" or "y" is given to the 'which'
#' argument. easy_remove_x_axis_text and easy_remove_y_axis_text remove just
#' the x or y axis text, respectively.
#'
#' @md
#' @param which which axis or axes to remove the text from, by default "both"
#' @param teach print longer equivalent \code{\link[ggplot2]{ggplot2}}
#' expression?
#'
#' @return  a \code{\link[ggplot2]{theme}} object  which can be used in
#' \code{\link[ggplot2]{ggplot2}} calls
#' @export
#'
#' @examples
#' library(ggplot2)
#' p <- ggplot(mtcars, aes(wt, mpg)) + geom_point()
#' p + easy_remove_axes_text()
#' p + easy_remove_x_axis_text()
#' p + easy_remove_axes_text("y")
#' p + easy_remove_y_axis_text(teach = TRUE)
easy_remove_axes_text <- function(which = c("both", "x", "y"), teach = FALSE) {
  which <- match.arg(which)
  remove_axis_components(
    "text", which, remove_fun_name("text", which), teach
  )
}

#' @export
#' @rdname easy_remove_axes_text
easy_remove_x_axis_text <- function(teach = FALSE) {
  easy_remove_axes_text("x", teach = teach)
}

#' @export
#' @rdname easy_remove_axes_text
easy_remove_y_axis_text <- function(teach = FALSE) {
  easy_remove_axes_text("y", teach = teach)
}

# Axis title --------------------------------------------------------------

#' Easily remove axis titles
#'
#' easy_remove_axes_title removes the title of both axes by default, or of only
#' the x or y axis if "x" or "y" is given to the 'which' argument.
#' easy_remove_x_axis_title and easy_remove_y_axis_title remove just the x or
#' y axis title, respectively.
#'
#' @md
#' @param which which axis or axes to remove the title from, by default "both"
#' @param teach print longer equivalent \code{\link[ggplot2]{ggplot2}}
#' expression?
#'
#' @return  a \code{\link[ggplot2]{theme}} object  which can be used in
#' \code{\link[ggplot2]{ggplot2}} calls
#' @export
#'
#' @examples
#' library(ggplot2)
#' p <- ggplot(mtcars, aes(wt, mpg)) + geom_point()
#' p + easy_remove_axes_title()
#' p + easy_remove_x_axis_title()
#' p + easy_remove_axes_title("y")
#' p + easy_remove_y_axis_title(teach = TRUE)
easy_remove_axes_title <- function(which = c("both", "x", "y"), teach = FALSE) {
  which <- match.arg(which)
  remove_axis_components(
    "title", which, remove_fun_name("title", which), teach
  )
}

#' @export
#' @rdname easy_remove_axes_title
easy_remove_x_axis_title <- function(teach = FALSE) {
  easy_remove_axes_title("x", teach = teach)
}

#' @export
#' @rdname easy_remove_axes_title
easy_remove_y_axis_title <- function(teach = FALSE) {
  easy_remove_axes_title("y", teach = teach)
}

# Axis line and ticks -----------------------------------------------------

#' Easily remove axis lines and ticks
#'
#' easy_remove_axes_line_ticks removes the axis line and the axis ticks. By default
#' it does so for both axes, but it can remove them from only the x or y axis
#' if "x" or "y" is given to the 'which' argument.
#' easy_remove_x_axis_line_ticks and easy_remove_y_axis_line_ticks remove the line and
#' ticks of just the x or y axis, respectively.
#'
#' @md
#' @param which which axis or axes to remove the line and ticks from,
#' by default "both"
#' @param teach print longer equivalent \code{\link[ggplot2]{ggplot2}}
#' expression?
#'
#' @return  a \code{\link[ggplot2]{theme}} object  which can be used in
#' \code{\link[ggplot2]{ggplot2}} calls
#' @export
#'
#' @examples
#' library(ggplot2)
#' p <- ggplot(mtcars, aes(wt, mpg)) + geom_point() + theme_classic()
#' p + easy_remove_axes_line_ticks()
#' p + easy_remove_x_axis_line_ticks()
#' p + easy_remove_axes_line_ticks("y")
#' p + easy_remove_y_axis_line_ticks(teach = TRUE)
easy_remove_axes_line_ticks <- function(which = c("both", "x", "y"), teach = FALSE) {
  which <- match.arg(which)
  remove_axis_components(
    c("line", "ticks"), which, remove_fun_name("line_ticks", which), teach
  )
}

#' @export
#' @rdname easy_remove_axes_line_ticks
easy_remove_x_axis_line_ticks <- function(teach = FALSE) {
  easy_remove_axes_line_ticks("x", teach = teach)
}

#' @export
#' @rdname easy_remove_axes_line_ticks
easy_remove_y_axis_line_ticks <- function(teach = FALSE) {
  easy_remove_axes_line_ticks("y", teach = teach)
}

# Helpers to make axis components transparent in ggplot2 ------------------
#
# Unlike element_blank(), a transparent element is still drawn (so the space
# it takes up in the layout is kept), it just can't be seen.

#' Internal: build a theme that makes axis components transparent
#'
#' @param what axis components to make transparent (`"line"` and/or `"ticks"`)
#' @param which `"both"`, `"x"` or `"y"`
#' @param fun_name name of the user-facing function, for the teach message
#' @param teach print equivalent ggplot2 expression?
#'
#' @return a \code{\link[ggplot2]{theme}} object
#' @keywords internal
#' @noRd
transparent_axis_components <- function(what, which, fun_name, teach = FALSE) {
  axis_suffix <- if (which == "both") "" else paste0(".", which)
  
  transparents <- lapply(
    what,
    function(x) ggplot2::element_line(colour = "transparent")
  )
  names(transparents) <- paste0("axis.", what, axis_suffix)
  
  if (teach) {
    transparent_strings <- lapply(
      what,
      function(x) " = element_line(colour = \"transparent\")"
    )
    args <- paste0(names(transparents), transparent_strings, collapse = ", ")
    message(paste0(fun_name, " call can be substituted with:"))
    message(strwrap(
      paste0("theme(", args, ")"),
      width = 80,
      exdent = 2,
      prefix = "\n",
      initial = ""
    ))
  }
  
  do.call(ggplot2::theme, transparents)
}

# Internal: name of the function the user called
transparent_fun_name <- function(base, which) {
  if (which == "both") {
    paste0("easy_transparent_axes_", base)
  } else {
    paste0("easy_transparent_", which, "_axis_", base)
  }
}

# Axis ticks --------------------------------------------------------------

#' Easily make axis ticks transparent
#'
#' easy_transparent_axes_ticks makes the ticks of both axes transparent by
#' default, or of only the x or y axis if "x" or "y" is given to the 'which'
#' argument. easy_transparent_x_axis_ticks and easy_transparent_y_axis_ticks
#' make just the x or y axis ticks transparent, respectively.
#'
#' Unlike \code{easy_remove_axes_ticks()}, the ticks are still drawn, just not
#' visible, so the space they take up is kept.
#'
#' @md
#' @param which which axis or axes to make the ticks transparent on,
#' by default "both"
#' @param teach print longer equivalent \code{\link[ggplot2]{ggplot2}}
#' expression?
#'
#' @return  a \code{\link[ggplot2]{theme}} object  which can be used in
#' \code{\link[ggplot2]{ggplot2}} calls
#' @export
#'
#' @examples
#' library(ggplot2)
#' p <- ggplot(mtcars, aes(wt, mpg)) + geom_point() + theme_classic()
#' p + easy_transparent_axes_ticks()
#' p + easy_transparent_x_axis_ticks()
#' p + easy_transparent_axes_ticks("y")
#' p + easy_transparent_y_axis_ticks(teach = TRUE)
easy_transparent_axes_ticks <- function(
    which = c("both", "x", "y"),
    teach = FALSE
) {
  which <- match.arg(which)
  transparent_axis_components(
    "ticks", which, transparent_fun_name("ticks", which), teach
  )
}

#' @export
#' @rdname easy_transparent_axes_ticks
easy_transparent_x_axis_ticks <- function(teach = FALSE) {
  easy_transparent_axes_ticks("x", teach = teach)
}

#' @export
#' @rdname easy_transparent_axes_ticks
easy_transparent_y_axis_ticks <- function(teach = FALSE) {
  easy_transparent_axes_ticks("y", teach = teach)
}

# Axis line and ticks -----------------------------------------------------

#' Easily make axis lines and ticks transparent
#'
#' easy_transparent_axes_line_ticks makes the axis line and the axis ticks
#' transparent. By default it does so for both axes, but it can do so for only
#' the x or y axis if "x" or "y" is given to the 'which' argument.
#' easy_transparent_x_axis_line_ticks and easy_transparent_y_axis_line_ticks
#' make the line and ticks of just the x or y axis transparent, respectively.
#'
#' Unlike \code{easy_remove_axes_line_ticks()}, the line and ticks are still
#' drawn, just not visible, so the space they take up is kept.
#'
#' @md
#' @param which which axis or axes to make the line and ticks transparent on,
#' by default "both"
#' @param teach print longer equivalent \code{\link[ggplot2]{ggplot2}}
#' expression?
#'
#' @return  a \code{\link[ggplot2]{theme}} object  which can be used in
#' \code{\link[ggplot2]{ggplot2}} calls
#' @export
#'
#' @examples
#' library(ggplot2)
#' p <- ggplot(mtcars, aes(wt, mpg)) + geom_point() + theme_classic()
#' p + easy_transparent_axes_line_ticks()
#' p + easy_transparent_x_axis_line_ticks()
#' p + easy_transparent_axes_line_ticks("y")
#' p + easy_transparent_y_axis_line_ticks(teach = TRUE)
easy_transparent_axes_line_ticks <- function(
    which = c("both", "x", "y"),
    teach = FALSE
) {
  which <- match.arg(which)
  transparent_axis_components(
    c("line", "ticks"),
    which,
    transparent_fun_name("line_ticks", which),
    teach
  )
}

#' @export
#' @rdname easy_transparent_axes_line_ticks
easy_transparent_x_axis_line_ticks <- function(teach = FALSE) {
  easy_transparent_axes_line_ticks("x", teach = teach)
}

#' @export
#' @rdname easy_transparent_axes_line_ticks
easy_transparent_y_axis_line_ticks <- function(teach = FALSE) {
  easy_transparent_axes_line_ticks("y", teach = teach)
}