# The steps of dr_zueridown() take their inputs as arguments,
# so most tests pass fixed inputs instead of looking at the machine.
# The snapshots of the printed output mock the steps (helper-dr.R),
# except for the real run at the end, which renders with LaTeX.

test_that("dr_zueridown() needs yaml before it starts", {
  expect_silent(dr_check_bootstrap("yaml", TRUE))
  expect_error(
    dr_check_bootstrap("yaml", FALSE),
    "needs the package yaml.\nInstall it with `install.packages(\"yaml\")`",
    fixed = TRUE
  )
})

test_that("the pandoc step needs pandoc 2.8", {
  expect_equal(
    dr_check_pandoc("3.10.2"),
    dr_result("pandoc", "ok", "pandoc 3.10.2.")
  )
  res <- dr_check_pandoc(NULL)
  expect_equal(res$status, "failure")
  expect_match(res$hint, "Install pandoc")
  res <- dr_check_pandoc("2.7.3")
  expect_equal(res$status, "failure")
  expect_equal(
    res$details,
    "pandoc 2.7.3, but rmarkdown needs pandoc >= 2.8."
  )
})

test_that("the LaTeX step needs XeLaTeX and tells where it is from", {
  version <- "XeTeX 3.14 (TeX Live 2026)"
  expect_equal(
    dr_check_latex(
      list(path = "/tinytex/bin/xelatex", tinytex = TRUE),
      version
    ),
    dr_result("LaTeX", "ok", "XeTeX 3.14 (TeX Live 2026), TinyTeX.")
  )
  expect_equal(
    dr_check_latex(
      list(path = "/usr/bin/xelatex", tinytex = FALSE),
      version
    )$details,
    "XeTeX 3.14 (TeX Live 2026), /usr/bin/xelatex."
  )
  res <- dr_check_latex(list(path = "", tinytex = FALSE), NA)
  expect_equal(res$status, "failure")
  expect_match(res$hint, "tinytex::install_tinytex()", fixed = TRUE)

  res <- dr_check_latex(list(path = "/tinytex/bin/xelatex", tinytex = TRUE), NA)
  expect_equal(res$status, "warning")
  expect_equal(res$details, "XeLaTeX of TinyTeX does not report its version.")
})

test_that("XeLaTeX is found in TinyTeX also if it is not on the PATH", {
  # executables in the platform folders of a TeX installation
  make_bin <- function(root, platform, programs) {
    windows <- .Platform$OS.type == "windows"
    ext <- c(tlmgr = ".bat", xelatex = ".exe")
    bin <- file.path(root, "bin", platform)
    dir.create(bin, recursive = TRUE)
    files <- file.path(bin, paste0(programs, if (windows) ext[programs]))
    file.create(files)
    Sys.chmod(files, "755")
    files
  }
  root <- withr::local_tempdir()
  # another platform without tlmgr, which tinytex does not use
  make_bin(root, "aarch64-linux", "xelatex")
  xelatex <- make_bin(root, "x86_64-linux", c("tlmgr", "xelatex"))[[2]]
  withr::local_envvar(PATH = "")
  local_mocked_bindings(
    tinytex_root = function(...) root,
    is_tinytex = function() TRUE,
    .package = "tinytex"
  )
  expect_equal(dr_find_xelatex(), list(path = xelatex, tinytex = TRUE))

  # neither TinyTeX nor XeLaTeX on the PATH
  local_mocked_bindings(
    tinytex_root = function(...) "",
    is_tinytex = function() FALSE,
    .package = "tinytex"
  )
  expect_equal(dr_find_xelatex(), list(path = "", tinytex = FALSE))
})

test_that("the package folder step checks the characters of the path", {
  expect_equal(
    dr_check_package_folder("/library/zueridown/indiedown"),
    dr_result("Package folder", "ok", "/library/zueridown/indiedown.")
  )
  res <- dr_check_package_folder("/OneDrive - Acme, Inc/zueridown/indiedown")
  expect_equal(res$status, "failure")
  expect_match(res$details, "contains `,`", fixed = TRUE)
  expect_match(res$hint, "^Install the package in a folder without")

  res <- dr_check_package_folder("/a #b/zueridown/indiedown")
  expect_equal(res$status, "failure")
  expect_match(res$details, "breaks `default.yaml`", fixed = TRUE)
})

test_that("the package folder needs the characters for LaTeX only with the fallback font", {
  res <- dr_check_package_folder(
    "/OneDrive - Acme, Inc/zueridown/indiedown",
    fallback = FALSE
  )
  expect_equal(res$status, "warning")
  expect_match(res$hint, "not with the bundled TeX Gyre Heros", fixed = TRUE)

  # stops every render
  res <- dr_check_package_folder("/a #b/zueridown/indiedown", fallback = FALSE)
  expect_equal(res$status, "failure")
})

test_that("the font step finds the installed fonts", {
  local_mocked_bindings(
    font_dirs = function(...) NULL,
    installed_font_names = function() {
      c("HelveticaNeueLTPro-Md", "HelveticaNeueLTPro-Hv")
    }
  )
  res <- dr_check_fonts(mainfont = NULL, font_path = NULL)
  expect_equal(res$status, "ok")
  expect_equal(
    res$details,
    "HelveticaNeueLTPro-Md and HelveticaNeueLTPro-Hv installed."
  )
  expect_false(res$fallback)
})

test_that("the font step finds the font files in the folder of the option", {
  local_mocked_bindings(
    font_dirs = function(...) NULL,
    installed_font_names = function() character()
  )
  dir <- copy_fonts(
    withr::local_tempdir(),
    licensed_files,
    licensed_names
  )
  res <- dr_check_fonts(mainfont = NULL, font_path = dir)
  expect_equal(res$status, "ok")
  expect_equal(
    res$details,
    paste0(
      "HelveticaNeueLTPro-Md and HelveticaNeueLTPro-Hv as font files in ",
      dir,
      "."
    )
  )
  expect_false(res$fallback)
})

test_that("the font step names the font files if the fonts are missing", {
  local_mocked_bindings(
    font_dirs = function(...) NULL,
    installed_font_names = function() character()
  )
  res <- dr_check_fonts(mainfont = NULL, font_path = NULL)
  expect_equal(res$status, "warning")
  expect_equal(
    res$details,
    paste(
      "HelveticaNeueLTPro-Md and HelveticaNeueLTPro-Hv not found,",
      "the bundled TeX Gyre Heros is used instead."
    )
  )
  expect_equal(
    res$hint,
    paste(
      "Install the font files \"HelveticaNeueLTPro-Md\" and",
      "\"HelveticaNeueLTPro-Hv\" (.otf or .ttf) separately, see `?zueridown`."
    )
  )
  expect_true(res$fallback)

  # one of two faces
  local_mocked_bindings(installed_font_names = function() {
    "HelveticaNeueLTPro-Md"
  })
  res <- dr_check_fonts(mainfont = NULL, font_path = NULL)
  expect_equal(res$status, "warning")
  expect_match(res$details, "Missing: \"HelveticaNeueLTPro-Hv\"", fixed = TRUE)

  # without fc-list
  local_mocked_bindings(installed_font_names = function() NULL)
  res <- dr_check_fonts(mainfont = NULL, font_path = NULL)
  expect_equal(res$status, "warning")
  expect_match(res$hint, "fc-list is not available", fixed = TRUE)
})

test_that("the font step follows the option of the main font", {
  local_mocked_bindings(
    font_dirs = function(...) NULL,
    installed_font_names = function() "DejaVu Sans"
  )
  res <- dr_check_fonts(mainfont = "DejaVu Sans", font_path = NULL)
  expect_equal(res$status, "ok")
  expect_equal(
    res$details,
    paste(
      "\"DejaVu Sans\" from the option `zueridown.mainfont`,",
      "instead of HelveticaNeueLTPro-Md and HelveticaNeueLTPro-Hv."
    )
  )
  expect_false(res$fallback)

  res <- dr_check_fonts(mainfont = "Missing Sans", font_path = NULL)
  expect_equal(res$status, "warning")
  expect_equal(
    res$details,
    paste(
      "\"Missing Sans\" from the option `zueridown.mainfont` was not found,",
      "the bundled TeX Gyre Heros is used instead."
    )
  )
  expect_match(res$hint, "Check the option `zueridown.mainfont`", fixed = TRUE)
  expect_true(res$fallback)
})

test_that("the font step runs fc-list once more for the option of the main font", {
  calls <- 0
  local_mocked_bindings(
    font_dirs = function(...) NULL,
    installed_font_names = function() {
      calls <<- calls + 1
      "DejaVu Sans"
    }
  )
  expect_equal(
    dr_check_fonts(mainfont = "DejaVu Sans", font_path = NULL)$status,
    "ok"
  )
  expect_equal(calls, 2)
})

test_that("the font step tells a main font that it cannot check", {
  local_mocked_bindings(
    font_dirs = function(...) NULL,
    installed_font_names = function() character()
  )
  # a font file, which LaTeX looks up itself
  res <- dr_check_fonts(mainfont = "missing.otf", font_path = NULL)
  expect_equal(res$status, "warning")
  expect_equal(
    res$details,
    paste(
      "\"missing.otf\" from the option `zueridown.mainfont` is used unchecked,",
      "instead of HelveticaNeueLTPro-Md and HelveticaNeueLTPro-Hv."
    )
  )
  expect_match(res$hint, "check the option `zueridown.mainfont`", fixed = TRUE)
  expect_false(res$fallback)

  # the file of the bundled font, which LaTeX finds in the TeX installation
  res <- dr_check_fonts(mainfont = "texgyreheros-regular.otf", font_path = NULL)
  expect_equal(res$status, "warning")
  expect_match(res$details, "is used unchecked", fixed = TRUE)
  expect_false(res$fallback)

  # a font name without fc-list
  local_mocked_bindings(installed_font_names = function() NULL)
  res <- dr_check_fonts(mainfont = "Some Sans", font_path = NULL)
  expect_equal(res$status, "warning")
  expect_match(res$details, "is used unchecked", fixed = TRUE)
})

test_that("the summary names the main font of the option if it is missing", {
  # the output with cli
  skip_if_not_installed("cli", "3.4.0")
  steps <- data.frame(step = "Fonts", status = "warning")
  expect_snapshot({
    dr_show_summary(
      steps,
      "/tmp/x.pdf",
      fallback = TRUE,
      mainfont = "Missing Sans"
    )
    dr_show_summary(steps, "/tmp/x.pdf", fallback = TRUE, mainfont = NULL)
  })
})

test_that("the font step leaves the message of the next render as it was", {
  local_mocked_bindings(
    font_dirs = function(...) NULL,
    installed_font_names = function() character(),
    font_messages = new.env()
  )
  font_messages[["shown before"]] <- TRUE
  expect_silent(dr_check_fonts(mainfont = NULL, font_path = NULL))
  expect_identical(ls(font_messages), "shown before")
  expect_message(
    apply_default_yaml(list()),
    "Preferred font \"HelveticaNeueLTPro-Md\" was not found"
  )
})

test_that("the font step fails for font files in a folder that LaTeX does not accept", {
  local_mocked_bindings(
    font_dirs = function(...) NULL,
    installed_font_names = function() character()
  )
  dir <- copy_fonts(
    file.path(withr::local_tempdir(), "Acme, Inc"),
    licensed_files,
    licensed_names
  )
  res <- dr_check_fonts(mainfont = NULL, font_path = dir)
  expect_equal(res$status, "failure")
  expect_match(res$details, "contains `,`", fixed = TRUE)
  expect_match(res$hint, "zueridown.font_path", fixed = TRUE)
})

test_that("a failed render names the option of the main font", {
  local_mocked_bindings(
    render = function(...) stop("LaTeX failed to compile.\nSee the log."),
    .package = "rmarkdown"
  )
  dir <- withr::local_tempdir()
  res <- suppressMessages(dr_check_render(mainfont = "missing.otf", dir = dir))
  expect_equal(res$status, "failure")
  expect_equal(res$details, "failed: LaTeX failed to compile.")
  expect_equal(
    res$hint,
    paste0(
      "Check the font \"missing.otf\" of the option `zueridown.mainfont`. ",
      "See the messages above and the files in ",
      normalizePath(dir, "/"),
      "."
    )
  )
})

test_that("cli counts from version 3.4.0", {
  local_mocked_bindings(dr_cli_version = function() package_version("3.3.0"))
  expect_false(dr_has_cli())
  local_mocked_bindings(dr_cli_version = function() NULL)
  expect_false(dr_has_cli())
  local_mocked_bindings(dr_cli_version = function() package_version("3.4.0"))
  expect_true(dr_has_cli())
})

test_that("a step with an unknown status is an internal error", {
  expect_error(dr_show_step(dr_result("R", "fine", "R 4.5.3.")), "fine")
  local_mocked_bindings(dr_has_cli = function() FALSE)
  expect_error(
    dr_show_step(dr_result("R", "fine", "R 4.5.3.")),
    "Unknown status \"fine\" of \"R: R 4.5.3.\".",
    fixed = TRUE
  )
})

test_that("the test document is a link to the file with cli", {
  # the output with cli
  skip_if_not_installed("cli", "3.4.0")
  withr::local_options(cli.hyperlink = TRUE, cli.num_colors = 256)
  steps <- data.frame(step = "Fonts", status = "ok")
  messages <- character()
  withCallingHandlers(
    dr_show_summary(steps, "/tmp/a b/dr_zueridown.pdf"),
    message = function(m) {
      messages <<- c(messages, conditionMessage(m))
      invokeRestart("muffleMessage")
    }
  )
  expect_match(
    messages,
    "\033]8;;file:///tmp/a b/dr_zueridown.pdf\a/tmp/a b/dr_zueridown.pdf\033]8;;\a",
    fixed = TRUE,
    all = FALSE
  )
})

test_that("a failing step shows what to do", {
  # the output with cli
  skip_if_not_installed("cli", "3.4.0")
  expect_snapshot({
    dr_show_step(dr_result("R", "ok", "R 4.5.3."))
    dr_show_step(dr_result("Fonts", "warning", "not found.", "Install {them}."))
    dr_show_step(dr_result(
      "LaTeX",
      "failure",
      "not found.",
      "Install TinyTeX."
    ))
    dr_show_step(dr_result("Test render", "skipped", "skipped."))
  })
})

test_that("dr_zueridown() links to the PDF if all is good", {
  # the output with cli
  skip_if_not_installed("cli", "3.4.0")
  local_dr_steps()
  expect_snapshot(res <- dr_zueridown())
  expect_equal(res$pdf, "/tmp/dr_zueridown-1/dr_zueridown.pdf")
  expect_equal(res$steps$status, rep("ok", 5))
})

test_that("dr_zueridown() renders without the fonts and asks to install them", {
  # the output with cli
  skip_if_not_installed("cli", "3.4.0")
  local_dr_steps(fonts = "warning")
  expect_snapshot(res <- dr_zueridown())
  expect_equal(res$pdf, "/tmp/dr_zueridown-1/dr_zueridown.pdf")
  expect_equal(res$steps$status[res$steps$step == "Fonts"], "warning")
})

test_that("without cli, dr_zueridown() shows plain messages", {
  local_dr_steps(fonts = "warning")
  local_mocked_bindings(dr_has_cli = function() FALSE)
  expect_snapshot(res <- dr_zueridown())
  expect_equal(res$pdf, "/tmp/dr_zueridown-1/dr_zueridown.pdf")
})

test_that("without cli, the test render says that it runs", {
  local_mocked_bindings(dr_has_cli = function() FALSE)
  local_mocked_bindings(
    render = function(input, output_dir, ...) {
      pdf <- file.path(output_dir, "dr_zueridown.pdf")
      file.create(pdf)
      pdf
    },
    .package = "rmarkdown"
  )
  expect_message(
    res <- dr_check_render(dir = withr::local_tempdir()),
    "[info] Rendering a test document",
    fixed = TRUE
  )
  expect_equal(res$status, "ok")
})

test_that("dr_zueridown() skips the test render after a failure", {
  # the output with cli
  skip_if_not_installed("cli", "3.4.0")
  local_dr_steps(latex = "failure", render = FALSE)
  expect_snapshot(res <- dr_zueridown())
  expect_identical(res$pdf, NA_character_)
  expect_equal(
    res$steps$status,
    c("ok", "failure", "ok", "ok", "skipped")
  )
})

test_that("dr_zueridown() renders a PDF without the fonts", {
  # the output with cli
  skip_if_not_installed("cli", "3.4.0")
  # Not skipped on CI, which has pandoc and LaTeX
  skip_if_not(rmarkdown::pandoc_available(), "pandoc is not available")
  skip_if_not(nzchar(dr_find_xelatex()$path), "XeLaTeX is not available")
  # The preferred font is missing, also where it is installed
  local_mocked_bindings(
    font_dirs = function(...) NULL,
    installed_font_names = function() character()
  )
  withr::local_options(
    zueridown.font_path = NULL,
    zueridown.mainfont = NULL,
    cli.width = 1000
  )
  shown <- ls(font_messages)

  expect_snapshot(
    res <- only_cli_messages(dr_zueridown()),
    transform = scrub_dr
  )

  expect_equal(res$steps$status[res$steps$step == "Fonts"], "warning")
  expect_equal(res$steps$status[res$steps$step == "Test render"], "ok")
  expect_true(file.exists(res$pdf))
  expect_setequal(
    list.files(dirname(res$pdf)),
    c("dr_zueridown.Rmd", "dr_zueridown.pdf")
  )
  # the next render shows the message about the font
  expect_identical(ls(font_messages), shown)
  unlink(dirname(res$pdf), recursive = TRUE)
})
