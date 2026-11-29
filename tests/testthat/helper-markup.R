# Markup snapshots of the cd_*() helpers, see test-cd-markup.R.
#
# The LaTeX that these helpers write holds the installation path of the
# package, from `indiedown_path_tex()` and `system.file()`, as is or after
# `normalizePath()`. It differs between machines, so `scrub_package_path()`
# replaces it by `<zueridown>` in the snapshots.

# The forms of the package's installation path as they appear in the LaTeX:
# as `system.file()` returns it and normalized, both through `sanitize_tex()`,
# longest first, so that no form is replaced only in part.
package_path_forms <- function() {
  root <- system.file(package = "zueridown")
  forms <- unique(sanitize_tex(c(
    root,
    normalizePath(root, winslash = "/", mustWork = TRUE)
  )))
  forms[order(nchar(forms), decreasing = TRUE)]
}

# A `transform` for `expect_snapshot()` that replaces the installation path
# of the package by `<zueridown>`.
scrub_package_path <- function(lines) {
  for (form in package_path_forms()) {
    lines <- gsub(form, "<zueridown>", lines, fixed = TRUE)
  }
  lines
}

# Shows the LaTeX `markup` from a cd_*() helper, a `knit_asis` object,
# as the lines that knitr writes into the document.
show_markup <- function(markup) {
  writeLines(as.character(markup))
}

# Skips a test in a locale without UTF-8, where "Zürich" in the markup
# is printed differently. Called in each test rather than once per file,
# because testthat deletes the snapshots of a file that skips as a whole.
skip_if_no_utf8 <- function() {
  testthat::skip_if_not(
    l10n_info()[["UTF-8"]],
    "the markup needs a UTF-8 locale"
  )
}
