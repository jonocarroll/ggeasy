context("remove axes")

expect_eqNe <- function(...) expect_equal(..., check.environment = FALSE)

p <- ggplot2::ggplot(mtcars, ggplot2::aes(mpg, hp)) + geom_point()
p_classic <- p + ggplot2::theme_classic()

test_that("no argument", {
  hard_res_no_arg_both <- p_classic +
    ggplot2::theme(
      axis.title = ggplot2::element_blank(),
      axis.line = ggplot2::element_blank(),
      axis.ticks = ggplot2::element_blank(),
      axis.text = ggplot2::element_blank()
    )
  easy_res_no_arg_both <- p_classic + easy_remove_axes()
  expect_eqNe(hard_res_no_arg_both, easy_res_no_arg_both)
  
  hard_res_no_arg_x <- p_classic +
    ggplot2::theme(
      axis.title.x = ggplot2::element_blank(),
      axis.line.x = ggplot2::element_blank(),
      axis.ticks.x = ggplot2::element_blank(),
      axis.text.x = ggplot2::element_blank()
    )
  easy_res_no_arg_x <- p_classic + easy_remove_x_axis()
  expect_eqNe(hard_res_no_arg_x, easy_res_no_arg_x)
  
  hard_res_no_arg_y <- p_classic +
    ggplot2::theme(
      axis.title.y = ggplot2::element_blank(),
      axis.line.y = ggplot2::element_blank(),
      axis.ticks.y = ggplot2::element_blank(),
      axis.text.y = ggplot2::element_blank()
    )
  easy_res_no_arg_y <- p_classic + easy_remove_y_axis()
  expect_eqNe(hard_res_no_arg_y, easy_res_no_arg_y)
})

test_that("explicit axis", {
  hard_res_x_all <- p_classic +
    ggplot2::theme(
      axis.title.x = ggplot2::element_blank(),
      axis.line.x = ggplot2::element_blank(),
      axis.ticks.x = ggplot2::element_blank(),
      axis.text.x = ggplot2::element_blank()
    )
  easy_res_x_all <- p_classic + easy_remove_axes("x")
  easy_res_x_all_call <- p_classic + easy_remove_x_axis()
  expect_eqNe(hard_res_x_all, easy_res_x_all)
  expect_eqNe(hard_res_x_all, easy_res_x_all_call)
  
  hard_res_x_ticks <- p_classic +
    ggplot2::theme(
      axis.ticks.x = ggplot2::element_blank(),
    )
  easy_res_x_ticks <- p_classic + easy_remove_axes("x", "ticks")
  easy_res_x_ticks_call <- p_classic + easy_remove_x_axis("ticks")
  expect_eqNe(hard_res_x_ticks, easy_res_x_ticks)
  expect_eqNe(hard_res_x_ticks, easy_res_x_ticks_call)
  
  hard_res_x_title <- p +
    ggplot2::theme(
      axis.title.x = ggplot2::element_blank(),
    )
  easy_res_x_title <- p + easy_remove_axes("x", "title")
  easy_res_x_title_call <- p + easy_remove_x_axis("title")
  expect_eqNe(hard_res_x_title, easy_res_x_title)
  expect_eqNe(hard_res_x_title, easy_res_x_title_call)
  
  hard_res_x_line <- p_classic +
    ggplot2::theme(
      axis.line.x = ggplot2::element_blank(),
    )
  easy_res_x_line <- p_classic + easy_remove_axes("x", "line")
  easy_res_x_line_call <- p_classic + easy_remove_x_axis("line")
  expect_eqNe(hard_res_x_line, easy_res_x_line)
  expect_eqNe(hard_res_x_line, easy_res_x_line_call)
  
  hard_res_x_text <- p +
    ggplot2::theme(
      axis.text.x = ggplot2::element_blank(),
    )
  easy_res_x_text <- p + easy_remove_axes("x", "text")
  easy_res_x_text_call <- p + easy_remove_x_axis("text")
  expect_eqNe(hard_res_x_text, easy_res_x_text)
  expect_eqNe(hard_res_x_text, easy_res_x_text_call)
})

test_that("multiple components", {
  hard_res_x_tickstitle <- p_classic +
    ggplot2::theme(
      axis.title.x = ggplot2::element_blank(),
      axis.ticks.x = ggplot2::element_blank()
    )
  easy_res_x_tickstitle <- p_classic + easy_remove_axes("x", c("ticks", "title"))
  easy_res_x_tickstitle_call <- p_classic + easy_remove_x_axis(c("ticks", "title"))
  expect_eqNe(hard_res_x_tickstitle, easy_res_x_tickstitle)
  expect_eqNe(hard_res_x_tickstitle, easy_res_x_tickstitle_call)
  
  hard_res_both_tickstitle <- p_classic +
    ggplot2::theme(
      axis.title = ggplot2::element_blank(),
      axis.ticks = ggplot2::element_blank()
    )
  easy_res_both_noarg_tickstitle <- p_classic +
    easy_remove_axes(what = c("ticks", "title"))
  easy_res_both_tickstitle <- p_classic + easy_remove_axes("both", c("ticks", "title"))
  expect_eqNe(hard_res_both_tickstitle, easy_res_both_noarg_tickstitle)
  expect_eqNe(hard_res_both_tickstitle, easy_res_both_tickstitle)
})

test_that("teach argument produces working code", {
  easy_res_test_teach <- easy_remove_axes(what = c("ticks", "title"))
  teach_message <- capture_messages({
    p_classic + easy_remove_axes(what = c("ticks", "title"), teach = TRUE)
  })[2]
  teach_res <- rlang::eval_bare(rlang::parse_expr(teach_message))
  expect_eqNe(easy_res_test_teach, teach_res)
  
  easy_res_test_teach <- easy_remove_axes("x", what = c("ticks", "title"))
  teach_message <- capture_messages({
    p_classic + easy_remove_x_axis(what = c("ticks", "title"), teach = TRUE)
  })[2]
  teach_res <- rlang::eval_bare(rlang::parse_expr(teach_message))
  expect_eqNe(easy_res_test_teach, teach_res)
  
  easy_res_test_teach <- easy_remove_axes()
  teach_message <- capture_messages({
    p_classic + easy_remove_axes(teach = TRUE)
  })[2]
  teach_res <- rlang::eval_bare(rlang::parse_expr(teach_message))
  expect_eqNe(easy_res_test_teach, teach_res)
})

context("remove axes parts")

expect_eqNe <- function(...) expect_equal(..., check.environment = FALSE)

p <- ggplot2::ggplot(mtcars, ggplot2::aes(mpg, hp)) + geom_point()
p_classic <- p + ggplot2::theme_classic()

test_that("easy_remove_axes_line", {
  hard_res_both <- p_classic +
    ggplot2::theme(axis.line = ggplot2::element_blank())
  easy_res_both <- p_classic + easy_remove_axes_line()
  easy_res_both_arg <- p_classic + easy_remove_axes_line("both")
  expect_eqNe(hard_res_both, easy_res_both)
  expect_eqNe(hard_res_both, easy_res_both_arg)
  
  hard_res_x <- p_classic +
    ggplot2::theme(axis.line.x = ggplot2::element_blank())
  easy_res_x <- p_classic + easy_remove_axes_line("x")
  easy_res_x_call <- p_classic + easy_remove_x_axis_line()
  expect_eqNe(hard_res_x, easy_res_x)
  expect_eqNe(hard_res_x, easy_res_x_call)
  
  hard_res_y <- p_classic +
    ggplot2::theme(axis.line.y = ggplot2::element_blank())
  easy_res_y <- p_classic + easy_remove_axes_line("y")
  easy_res_y_call <- p_classic + easy_remove_y_axis_line()
  expect_eqNe(hard_res_y, easy_res_y)
  expect_eqNe(hard_res_y, easy_res_y_call)
})

test_that("easy_remove_axes_ticks", {
  hard_res_both <- p_classic +
    ggplot2::theme(axis.ticks = ggplot2::element_blank())
  easy_res_both <- p_classic + easy_remove_axes_ticks()
  easy_res_both_arg <- p_classic + easy_remove_axes_ticks("both")
  expect_eqNe(hard_res_both, easy_res_both)
  expect_eqNe(hard_res_both, easy_res_both_arg)
  
  hard_res_x <- p_classic +
    ggplot2::theme(axis.ticks.x = ggplot2::element_blank())
  easy_res_x <- p_classic + easy_remove_axes_ticks("x")
  easy_res_x_call <- p_classic + easy_remove_x_axis_ticks()
  expect_eqNe(hard_res_x, easy_res_x)
  expect_eqNe(hard_res_x, easy_res_x_call)
  
  hard_res_y <- p_classic +
    ggplot2::theme(axis.ticks.y = ggplot2::element_blank())
  easy_res_y <- p_classic + easy_remove_axes_ticks("y")
  easy_res_y_call <- p_classic + easy_remove_y_axis_ticks()
  expect_eqNe(hard_res_y, easy_res_y)
  expect_eqNe(hard_res_y, easy_res_y_call)
})

test_that("easy_remove_axes_text", {
  hard_res_both <- p +
    ggplot2::theme(axis.text = ggplot2::element_blank())
  easy_res_both <- p + easy_remove_axes_text()
  easy_res_both_arg <- p + easy_remove_axes_text("both")
  expect_eqNe(hard_res_both, easy_res_both)
  expect_eqNe(hard_res_both, easy_res_both_arg)
  
  hard_res_x <- p +
    ggplot2::theme(axis.text.x = ggplot2::element_blank())
  easy_res_x <- p + easy_remove_axes_text("x")
  easy_res_x_call <- p + easy_remove_x_axis_text()
  expect_eqNe(hard_res_x, easy_res_x)
  expect_eqNe(hard_res_x, easy_res_x_call)
  
  hard_res_y <- p +
    ggplot2::theme(axis.text.y = ggplot2::element_blank())
  easy_res_y <- p + easy_remove_axes_text("y")
  easy_res_y_call <- p + easy_remove_y_axis_text()
  expect_eqNe(hard_res_y, easy_res_y)
  expect_eqNe(hard_res_y, easy_res_y_call)
})

test_that("easy_remove_axes_title", {
  hard_res_both <- p +
    ggplot2::theme(axis.title = ggplot2::element_blank())
  easy_res_both <- p + easy_remove_axes_title()
  easy_res_both_arg <- p + easy_remove_axes_title("both")
  expect_eqNe(hard_res_both, easy_res_both)
  expect_eqNe(hard_res_both, easy_res_both_arg)
  
  hard_res_x <- p +
    ggplot2::theme(axis.title.x = ggplot2::element_blank())
  easy_res_x <- p + easy_remove_axes_title("x")
  easy_res_x_call <- p + easy_remove_x_axis_title()
  expect_eqNe(hard_res_x, easy_res_x)
  expect_eqNe(hard_res_x, easy_res_x_call)
  
  hard_res_y <- p +
    ggplot2::theme(axis.title.y = ggplot2::element_blank())
  easy_res_y <- p + easy_remove_axes_title("y")
  easy_res_y_call <- p + easy_remove_y_axis_title()
  expect_eqNe(hard_res_y, easy_res_y)
  expect_eqNe(hard_res_y, easy_res_y_call)
})

test_that("easy_remove_axes_line_ticks", {
  hard_res_both <- p_classic +
    ggplot2::theme(
      axis.line = ggplot2::element_blank(),
      axis.ticks = ggplot2::element_blank()
    )
  easy_res_both <- p_classic + easy_remove_axes_line_ticks()
  easy_res_both_arg <- p_classic + easy_remove_axes_line_ticks("both")
  expect_eqNe(hard_res_both, easy_res_both)
  expect_eqNe(hard_res_both, easy_res_both_arg)
  
  hard_res_x <- p_classic +
    ggplot2::theme(
      axis.line.x = ggplot2::element_blank(),
      axis.ticks.x = ggplot2::element_blank()
    )
  easy_res_x <- p_classic + easy_remove_axes_line_ticks("x")
  easy_res_x_call <- p_classic + easy_remove_x_axis_line_ticks()
  expect_eqNe(hard_res_x, easy_res_x)
  expect_eqNe(hard_res_x, easy_res_x_call)
  
  hard_res_y <- p_classic +
    ggplot2::theme(
      axis.line.y = ggplot2::element_blank(),
      axis.ticks.y = ggplot2::element_blank()
    )
  easy_res_y <- p_classic + easy_remove_axes_line_ticks("y")
  easy_res_y_call <- p_classic + easy_remove_y_axis_line_ticks()
  expect_eqNe(hard_res_y, easy_res_y)
  expect_eqNe(hard_res_y, easy_res_y_call)
})

test_that("invalid which argument errors", {
  expect_error(easy_remove_axes_line("z"))
  expect_error(easy_remove_axes_ticks("z"))
  expect_error(easy_remove_axes_text("z"))
  expect_error(easy_remove_axes_title("z"))
  expect_error(easy_remove_axes_line_ticks("z"))
})

test_that("teach argument produces working code", {
  easy_res_test_teach <- easy_remove_axes_line()
  teach_message <- capture_messages({
    p_classic + easy_remove_axes_line(teach = TRUE)
  })[2]
  teach_res <- rlang::eval_bare(rlang::parse_expr(teach_message))
  expect_eqNe(easy_res_test_teach, teach_res)
  
  easy_res_test_teach <- easy_remove_axes_ticks("x")
  teach_message <- capture_messages({
    p_classic + easy_remove_x_axis_ticks(teach = TRUE)
  })[2]
  teach_res <- rlang::eval_bare(rlang::parse_expr(teach_message))
  expect_eqNe(easy_res_test_teach, teach_res)
  
  easy_res_test_teach <- easy_remove_axes_text("y")
  teach_message <- capture_messages({
    p + easy_remove_y_axis_text(teach = TRUE)
  })[2]
  teach_res <- rlang::eval_bare(rlang::parse_expr(teach_message))
  expect_eqNe(easy_res_test_teach, teach_res)
  
  easy_res_test_teach <- easy_remove_axes_title()
  teach_message <- capture_messages({
    p + easy_remove_axes_title(teach = TRUE)
  })[2]
  teach_res <- rlang::eval_bare(rlang::parse_expr(teach_message))
  expect_eqNe(easy_res_test_teach, teach_res)
  
  easy_res_test_teach <- easy_remove_axes_line_ticks()
  teach_message <- capture_messages({
    p_classic + easy_remove_axes_line_ticks(teach = TRUE)
  })[2]
  teach_res <- rlang::eval_bare(rlang::parse_expr(teach_message))
  expect_eqNe(easy_res_test_teach, teach_res)
  
  easy_res_test_teach <- easy_remove_axes_line_ticks("x")
  teach_message <- capture_messages({
    p_classic + easy_remove_x_axis_line_ticks(teach = TRUE)
  })[2]
  teach_res <- rlang::eval_bare(rlang::parse_expr(teach_message))
  expect_eqNe(easy_res_test_teach, teach_res)
})

test_that("teach message names the function called", {
  expect_match(
    capture_messages(easy_remove_axes_line(teach = TRUE))[1],
    "easy_remove_axes_line call can be substituted with:"
  )
  expect_match(
    capture_messages(easy_remove_x_axis_ticks(teach = TRUE))[1],
    "easy_remove_x_axis_ticks call can be substituted with:"
  )
  expect_match(
    capture_messages(easy_remove_y_axis_line_ticks(teach = TRUE))[1],
    "easy_remove_y_axis_line_ticks call can be substituted with:"
  )
})

context("transparent axes parts")

expect_eqNe <- function(...) expect_equal(..., check.environment = FALSE)

p <- ggplot2::ggplot(mtcars, ggplot2::aes(mpg, hp)) + geom_point()
p_classic <- p + ggplot2::theme_classic()

test_that("easy_transparent_axes_ticks", {
  hard_res_both <- p_classic +
    ggplot2::theme(
      axis.ticks = ggplot2::element_line(colour = "transparent")
    )
  easy_res_both <- p_classic + easy_transparent_axes_ticks()
  easy_res_both_arg <- p_classic + easy_transparent_axes_ticks("both")
  expect_eqNe(hard_res_both, easy_res_both)
  expect_eqNe(hard_res_both, easy_res_both_arg)
  
  hard_res_x <- p_classic +
    ggplot2::theme(
      axis.ticks.x = ggplot2::element_line(colour = "transparent")
    )
  easy_res_x <- p_classic + easy_transparent_axes_ticks("x")
  easy_res_x_call <- p_classic + easy_transparent_x_axis_ticks()
  expect_eqNe(hard_res_x, easy_res_x)
  expect_eqNe(hard_res_x, easy_res_x_call)
  
  hard_res_y <- p_classic +
    ggplot2::theme(
      axis.ticks.y = ggplot2::element_line(colour = "transparent")
    )
  easy_res_y <- p_classic + easy_transparent_axes_ticks("y")
  easy_res_y_call <- p_classic + easy_transparent_y_axis_ticks()
  expect_eqNe(hard_res_y, easy_res_y)
  expect_eqNe(hard_res_y, easy_res_y_call)
})

test_that("easy_transparent_axes_line_ticks", {
  hard_res_both <- p_classic +
    ggplot2::theme(
      axis.line = ggplot2::element_line(colour = "transparent"),
      axis.ticks = ggplot2::element_line(colour = "transparent")
    )
  easy_res_both <- p_classic + easy_transparent_axes_line_ticks()
  easy_res_both_arg <- p_classic + easy_transparent_axes_line_ticks("both")
  expect_eqNe(hard_res_both, easy_res_both)
  expect_eqNe(hard_res_both, easy_res_both_arg)
  
  hard_res_x <- p_classic +
    ggplot2::theme(
      axis.line.x = ggplot2::element_line(colour = "transparent"),
      axis.ticks.x = ggplot2::element_line(colour = "transparent")
    )
  easy_res_x <- p_classic + easy_transparent_axes_line_ticks("x")
  easy_res_x_call <- p_classic + easy_transparent_x_axis_line_ticks()
  expect_eqNe(hard_res_x, easy_res_x)
  expect_eqNe(hard_res_x, easy_res_x_call)
  
  hard_res_y <- p_classic +
    ggplot2::theme(
      axis.line.y = ggplot2::element_line(colour = "transparent"),
      axis.ticks.y = ggplot2::element_line(colour = "transparent")
    )
  easy_res_y <- p_classic + easy_transparent_axes_line_ticks("y")
  easy_res_y_call <- p_classic + easy_transparent_y_axis_line_ticks()
  expect_eqNe(hard_res_y, easy_res_y)
  expect_eqNe(hard_res_y, easy_res_y_call)
})

test_that("invalid which argument errors", {
  expect_error(easy_transparent_axes_ticks("z"))
  expect_error(easy_transparent_axes_line_ticks("z"))
})

test_that("teach argument produces working code", {
  easy_res_test_teach <- easy_transparent_axes_ticks()
  teach_message <- capture_messages({
    p_classic + easy_transparent_axes_ticks(teach = TRUE)
  })[2]
  teach_res <- rlang::eval_bare(rlang::parse_expr(teach_message))
  expect_eqNe(easy_res_test_teach, teach_res)
  
  easy_res_test_teach <- easy_transparent_axes_ticks("x")
  teach_message <- capture_messages({
    p_classic + easy_transparent_x_axis_ticks(teach = TRUE)
  })[2]
  teach_res <- rlang::eval_bare(rlang::parse_expr(teach_message))
  expect_eqNe(easy_res_test_teach, teach_res)
  
  easy_res_test_teach <- easy_transparent_axes_ticks("y")
  teach_message <- capture_messages({
    p_classic + easy_transparent_y_axis_ticks(teach = TRUE)
  })[2]
  teach_res <- rlang::eval_bare(rlang::parse_expr(teach_message))
  expect_eqNe(easy_res_test_teach, teach_res)
  
  easy_res_test_teach <- easy_transparent_axes_line_ticks()
  teach_message <- capture_messages({
    p_classic + easy_transparent_axes_line_ticks(teach = TRUE)
  })[2]
  teach_res <- rlang::eval_bare(rlang::parse_expr(teach_message))
  expect_eqNe(easy_res_test_teach, teach_res)
  
  easy_res_test_teach <- easy_transparent_axes_line_ticks("x")
  teach_message <- capture_messages({
    p_classic + easy_transparent_x_axis_line_ticks(teach = TRUE)
  })[2]
  teach_res <- rlang::eval_bare(rlang::parse_expr(teach_message))
  expect_eqNe(easy_res_test_teach, teach_res)
  
  easy_res_test_teach <- easy_transparent_axes_line_ticks("y")
  teach_message <- capture_messages({
    p_classic + easy_transparent_y_axis_line_ticks(teach = TRUE)
  })[2]
  teach_res <- rlang::eval_bare(rlang::parse_expr(teach_message))
  expect_eqNe(easy_res_test_teach, teach_res)
})

test_that("teach message names the function called", {
  expect_match(
    capture_messages(easy_transparent_axes_ticks(teach = TRUE))[1],
    "easy_transparent_axes_ticks call can be substituted with:"
  )
  expect_match(
    capture_messages(easy_transparent_x_axis_ticks(teach = TRUE))[1],
    "easy_transparent_x_axis_ticks call can be substituted with:"
  )
  expect_match(
    capture_messages(easy_transparent_y_axis_line_ticks(teach = TRUE))[1],
    "easy_transparent_y_axis_line_ticks call can be substituted with:"
  )
})