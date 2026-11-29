# The licensed font is not available on CI, so the system font lookup is mocked,
# and copies of the bundled TeX Gyre Heros stand in for its font files.

# Copies `files` from the bundled fonts to `dir`, renamed to `names`
copy_fonts <- function(dir, files, names = files) {
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)
  stopifnot(file.copy(
    file.path(indiedown_path("fonts"), files),
    file.path(dir, names)
  ))
  normalizePath(dir, "/")
}

# TeX Gyre Heros in the place of the files of Helvetica Neue LT Pro,
# with the italics as Medium and Heavy, to tell them from the fallback font
licensed_files <- c("texgyreheros-italic.otf", "texgyreheros-bolditalic.otf")
licensed_names <- c("HelveticaNeueLTPro-Md.otf", "HelveticaNeueLTPro-Hv.otf")

# The defaults of a format with a fallback font only
fallback <- list(mainfont = "fallback.otf")

licensed_options <- paste0(
  "mainfontoptions:Path=%s/,BoldFont=HelveticaNeueLTPro-Hv.otf,",
  "ItalicFont=HelveticaNeueLTPro-Md.otf,BoldItalicFont=HelveticaNeueLTPro-Md.otf"
)
