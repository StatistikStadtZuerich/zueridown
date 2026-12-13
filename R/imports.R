# The skeletons of the article templates call `library(kableExtra)`, `library(zueritheme)` and `library(zuericolors)`,
# so all three are installed with zueridown, but the package code itself does not call them.
# This function is never called.
# It references the packages with `::`, which keeps `R CMD check` from reporting the imports as unused,
# without loading the packages when zueridown loads.
#' @noRd
unused_imports <- function() {
  kableExtra::kable_styling
  zueritheme::ssz_theme
  zuericolors::get_zuericolors
}
