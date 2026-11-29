# Snapshots of the LaTeX markup that the cd_*() helpers write, without running
# LaTeX, unlike the PDF snapshots in test-visual.R. They are fast and the same
# on every platform with a UTF-8 locale: every input is fixed, including the
# dates and the document metadata, which is empty outside a render, and the
# installation path of the package is replaced by `<zueridown>` (helper-markup.R).
# The markup contains "Zürich", which other locales print differently,
# so each test skips without UTF-8 (skip_if_no_utf8() in helper-markup.R).

test_that("cd_page_title_box() writes the title page with a box", {
  skip_if_no_utf8()
  expect_snapshot(
    show_markup(cd_page_title_box(
      title = "Report Title",
      subtitle = "Subtitle",
      date = "January 1, 2026",
      subtitle_below = "Below the subtitle"
    )),
    transform = scrub_package_path
  )
  expect_snapshot(
    show_markup(cd_page_title_box(
      title = "Report Title",
      subtitle = "Subtitle",
      date = "January 1, 2026",
      color_palette = cd_color_palette("palette_contrast1"),
      title_size = "30pt",
      subtitle_size = "20pt",
      subtitle_below_size = "15pt"
    )),
    transform = scrub_package_path
  )
})

test_that("cd_page_title_photo() writes the title page with a photo", {
  skip_if_no_utf8()
  expect_snapshot(
    show_markup(cd_page_title_photo(
      title = "Report Title",
      subtitle = "Subtitle",
      date = "January 1, 2026",
      subtitle_below = "Below the subtitle"
    )),
    transform = scrub_package_path
  )
})

test_that("cd_page_impressum() writes the impressum", {
  skip_if_no_utf8()
  expect_snapshot(
    show_markup(cd_page_impressum(
      subtitle = "Subtitle",
      department = "Department",
      address = "Street 1, 8000 Zurich",
      tel = "+41 00 000 00 00",
      email = "info@example.com",
      web = "example.com",
      date = "January 1, 2026",
      authors = "Author One, Author Two",
      credit = "Photo credit"
    )),
    transform = scrub_package_path
  )
  expect_snapshot(
    show_markup(cd_page_impressum(
      subtitle = "Subtitle",
      date = "January 1, 2026",
      photo = FALSE,
      space = "1cm"
    )),
    transform = scrub_package_path
  )
})

test_that("cd_last_page() writes the last page", {
  skip_if_no_utf8()
  expect_snapshot(
    show_markup(cd_last_page(
      department = "Department",
      address = "Street 1, 8000 Zurich",
      tel = "+41 00 000 00 00"
    )),
    transform = scrub_package_path
  )
  expect_snapshot(
    show_markup(cd_last_page(
      color_palette = cd_color_palette("palette2"),
      arrow_qr = "qr"
    )),
    transform = scrub_package_path
  )
})

test_that("cd_footer() writes the page style with the footer", {
  skip_if_no_utf8()
  expect_snapshot(
    show_markup(cd_footer("Statistik Stadt Zurich | Report")),
    transform = scrub_package_path
  )
  expect_snapshot(
    show_markup(cd_footer()),
    transform = scrub_package_path
  )
})

test_that("cd_caption_subcaption() writes a caption with a subcaption", {
  skip_if_no_utf8()
  expect_snapshot(
    show_markup(cd_caption_subcaption(
      caption = "The caption",
      subcaption = "The subcaption",
      label = "fig:label"
    )),
    transform = scrub_package_path
  )
})

test_that("cd_big_paragraph() writes a big paragraph", {
  skip_if_no_utf8()
  expect_snapshot(
    show_markup(cd_big_paragraph("A paragraph in big letters.")),
    transform = scrub_package_path
  )
})

test_that("cd_page_table_of_contents() writes the table of contents", {
  skip_if_no_utf8()
  expect_snapshot(
    show_markup(cd_page_table_of_contents()),
    transform = scrub_package_path
  )
  expect_snapshot(
    show_markup(cd_page_table_of_contents(
      color_palette = cd_color_palette("palette_intone4"),
      toc_depth = 3
    )),
    transform = scrub_package_path
  )
})

test_that("the pages of lists and the glossary are written", {
  skip_if_no_utf8()
  expect_snapshot(
    show_markup(cd_page_table_of_figures()),
    transform = scrub_package_path
  )
  expect_snapshot(
    show_markup(cd_page_list_of_tables()),
    transform = scrub_package_path
  )
  expect_snapshot(
    show_markup(cd_page_glossary()),
    transform = scrub_package_path
  )
})

test_that("cd_color_palette() returns the colors of each palette", {
  skip_if_no_utf8()
  palettes <- c(
    "palette1",
    "palette2",
    "palette3",
    "palette_pastel1",
    "palette_pastel2",
    "palette_pastel3",
    "palette_intone1",
    "palette_intone2",
    "palette_intone3",
    "palette_intone4",
    "palette_intone5",
    "palette_contrast1",
    "palette_contrast2",
    "palette_contrast3"
  )
  expect_snapshot(str(lapply(setNames(nm = palettes), cd_color_palette)))
  expect_snapshot(cd_color_palette("none"), error = TRUE)
})

test_that("cd_format_date() writes an English date", {
  skip_if_no_utf8()
  # The locale "en_US" that cd_format_date() asks for is missing on some
  # systems, which warn and keep the current one: the C locale, with the same
  # English month names.
  withr::local_locale(c(LC_TIME = "C"))
  expect_snapshot({
    suppressWarnings(cd_format_date(as.Date("2026-01-01"), lang = "en-US"))
    suppressWarnings(cd_format_date(as.Date("2026-12-31"), lang = "en-US"))
  })
})

test_that("cd_format_date() writes a German date by default and for German", {
  skip_if_no_utf8()
  # German dates need no locale, so a C locale must not change them.
  withr::local_locale(c(LC_TIME = "C"))
  expect_snapshot({
    cd_format_date(as.Date("2026-03-01"))
    cd_format_date(as.Date("2026-03-01"), lang = "de_CH")
    cd_format_date(as.Date("2026-03-01"), lang = "de-CH")
    cd_format_date(as.Date("2026-03-01"), lang = "de_DE")
    cd_format_date(as.Date("2026-03-01"), lang = "de-DE")
    cd_format_date(as.Date("2026-03-01"), lang = "german")
    cd_format_date(as.Date(c("2026-01-01", "2026-12-31")), lang = "de-CH")
  })
})

test_that("cd_knit_chunk_opts() sets the chunk options", {
  skip_if_no_utf8()
  opts <- knitr::opts_chunk$get()
  withr::defer(knitr::opts_chunk$restore(opts))
  withr::local_options(knitr.table.format = NULL)
  chunk_opts <- c(
    "fig.width",
    "fig.height",
    "fig.pos",
    "cache",
    "message",
    "echo",
    "tidy"
  )

  expect_snapshot({
    cd_knit_chunk_opts(metadata = list())
    str(knitr::opts_chunk$get(chunk_opts))
    getOption("knitr.table.format")
    cd_knit_chunk_opts(metadata = list(wide = TRUE))
    str(knitr::opts_chunk$get(chunk_opts))
    cd_knit_chunk_opts(metadata = list(twocolumn = TRUE))
    str(knitr::opts_chunk$get(chunk_opts))
    cd_knit_chunk_opts(metadata = list(twocolumn = TRUE), fig.width = 5)
    str(knitr::opts_chunk$get(chunk_opts))
    cd_knit_chunk_opts(
      metadata = list(wide = TRUE),
      fig.height = 4,
      fig.pos = "t",
      cache = TRUE,
      message = TRUE,
      echo = TRUE,
      tidy = TRUE
    )
    str(knitr::opts_chunk$get(chunk_opts))
  })
})

test_that("cd_format_date() returns German dates in UTF-8 in any locale", {
  # Compares code points rather than snapshots, so that it runs without UTF-8.
  date <- as.Date(c("2026-03-09", NA, "2026-01-01"))
  x <- cd_format_date(date, lang = "de-CH")
  expect_identical(Encoding(x[[1]]), "UTF-8")
  expect_identical(
    utf8ToInt(x[[1]]),
    c(utf8ToInt("9. M"), 0xe4L, utf8ToInt("rz 2026"))
  )
  expect_identical(x[[2]], NA_character_)
  expect_identical(x[[3]], "1. Januar 2026")
  expect_identical(cd_format_date(as.Date(character()), "de-CH"), character())
})
