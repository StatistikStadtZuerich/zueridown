# Helpers for test-dr_zueridown.R

# Mocks the steps of `dr_zueridown()` with fixed results,
# with the status of the font step `fonts`, which uses the fallback font
# if it is not ok;
# the test render fails the test if it runs where it must not
local_dr_steps <- function(
  fonts = "ok",
  latex = "ok",
  render = TRUE,
  .local_envir = parent.frame()
) {
  font_hint <- if (fonts == "ok") NA_character_ else "Install the font files."
  testthat::local_mocked_bindings(
    dr_check_pandoc = function() dr_result("pandoc", "ok", "pandoc 3.10.2."),
    dr_check_latex = function() {
      if (latex == "ok") {
        dr_result("LaTeX", "ok", "XeTeX 3.14 (TeX Live 2026), TinyTeX.")
      } else {
        dr_result(
          "LaTeX",
          "failure",
          "XeLaTeX was not found.",
          "Install TinyTeX."
        )
      }
    },
    dr_check_fonts = function() {
      result <- dr_result("Fonts", fonts, "the fonts.", font_hint)
      result$fallback <- fonts != "ok"
      result
    },
    dr_check_package_folder = function(fallback) {
      dr_result("Package folder", "ok", "/library/zueridown/indiedown.")
    },
    dr_check_render = function(fallback) {
      if (!render) {
        testthat::fail("The test render ran.")
      }
      result <- dr_result("Test render", "ok", "PDF written.")
      result$pdf <- "/tmp/dr_zueridown-1/dr_zueridown.pdf"
      result
    },
    .env = .local_envir
  )
}

# Runs `code` and shows only the messages of cli, not those of a render,
# such as from tinytex when it installs LaTeX packages
only_cli_messages <- function(code) {
  withCallingHandlers(
    code,
    message = function(m) {
      if (!inherits(m, "cliMessage")) {
        invokeRestart("muffleMessage")
      }
    }
  )
}

# A `transform` for `expect_snapshot()` that replaces the versions and paths
# of a real run of `dr_zueridown()`
scrub_dr <- function(lines) {
  lines <- sub(
    "pandoc: pandoc [0-9]+([.][0-9]+)*",
    "pandoc: pandoc <version>",
    lines
  )
  lines <- sub("LaTeX: .*", "LaTeX: <version>", lines)
  lines <- sub("Package folder: .*", "Package folder: <path>", lines)
  gsub("[^ \"']*/dr_zueridown[.]pdf", "<tempdir>/dr_zueridown.pdf", lines)
}
