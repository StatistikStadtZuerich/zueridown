# Pixel-exact visual snapshots of the rendered PDF.
# See R/import-standalone-indiedown.R for the mechanism
# and for how to refresh the reference images.
# Each document is a plain R Markdown file in fixtures/,
# with a fixed date, static data, and no zueritheme or network assets,
# so the output is deterministic.
# The fixtures are UTF-8 with umlauts in their R chunks, whose output
# knitr would mangle in a locale without UTF-8 ("Z<U+00FC>rich"),
# so each test renders with the character type of the C.UTF-8 locale.
# `expect_pdf_snapshot()` takes the lines of the document, not a file,
# and `readLines()` without an encoding passes their bytes through as is.

test_that("a one-column report with a title box looks right", {
  # Cover with a title box, table of contents, lead paragraph,
  # numbered sections, a figure with a subcaption, a fixed and a floating
  # table, inline math and code, a footnote, the footer, and the last page
  withr::local_locale(c(LC_CTYPE = "C.UTF-8"))
  expect_pdf_snapshot(
    "report",
    readLines(test_path("fixtures", "report.Rmd"))
  )
})

test_that("a two-column report looks right", {
  # Text that flows from column to column and on to a second page,
  # a figure with a subcaption, a figure with a knitr caption,
  # and a table with a caption
  withr::local_locale(c(LC_CTYPE = "C.UTF-8"))
  expect_pdf_snapshot(
    "twocolumn",
    readLines(test_path("fixtures", "twocolumn.Rmd"))
  )
})

test_that("the title page with a photo looks right", {
  # The document is rendered in a temporary directory,
  # so it finds the small cover photo next to it through this option.
  # The photo makes a large snapshot, so the page is rasterized at 50 dpi.
  withr::local_options(
    zueridown.test_fixtures = normalizePath(test_path("fixtures"))
  )
  withr::local_locale(c(LC_CTYPE = "C.UTF-8"))
  expect_pdf_snapshot(
    "title-photo",
    readLines(test_path("fixtures", "title-photo.Rmd")),
    dpi = 50
  )
})
