#' Check the installation of zueridown
#'
#' `dr_zueridown()` checks step by step what zueridown needs to create a PDF,
#' and prints one line for each step, with what to do if the step is not ok:
#'
#' 1. pandoc;
#' 1. the LaTeX engine XeLaTeX, from TinyTeX or another TeX installation;
#' 1. the main font: Helvetica Neue LT Pro, whose font files
#'    `HelveticaNeueLTPro-Md` and `HelveticaNeueLTPro-Hv`
#'    must be installed separately,
#'    or the font of the option `zueridown.mainfont`, see [zueridown()];
#' 1. the folder of the package, whose path LaTeX must accept;
#' 1. a test render of a short document with the template into a new folder
#'    in [tempdir()].
#'
#' The test render also runs without the font,
#' with the bundled TeX Gyre Heros instead,
#' but not after a failure that stops every render,
#' such as a missing pandoc or LaTeX.
#' It can take a minute, more if TinyTeX installs missing LaTeX packages.
#' Finally, `dr_zueridown()` prints the path of the PDF.
#' With the package cli installed, the output has symbols and colors,
#' and the path is a clickable link where the console supports links,
#' e.g. in RStudio and Positron, and plain text otherwise.
#'
#' @return A list, invisibly, with the elements:
#'   * `steps`: a data frame with one row for each step and the columns
#'     `step`, `status` (`"ok"`, `"warning"`, `"failure"` or `"skipped"`),
#'     `details` and `hint`, which says what to do if the status is not ok
#'     and is `NA` otherwise;
#'   * `pdf`: the path of the PDF of the test render, or `NA` if none was written.
#'
#' @export
#' @examplesIf interactive()
#' dr_zueridown()
dr_zueridown <- function() {
  dr_check_bootstrap()

  steps <- list()
  check <- function(result) {
    dr_show_step(result)
    steps[[length(steps) + 1]] <<- result
    result
  }

  pandoc <- check(dr_check_pandoc())
  latex <- check(dr_check_latex())
  fonts <- check(dr_check_fonts())
  # unknown after a failure of the font step, which skips the render anyway
  fallback <- !isFALSE(fonts$fallback)
  folder <- check(dr_check_package_folder(fallback = fallback))

  # These failures stop every render, the render would only repeat them
  blocking <- list(pandoc, latex, fonts, folder)
  if (any(vapply(blocking, function(x) x$status == "failure", TRUE))) {
    render <- check(dr_result(
      "Test render",
      "skipped",
      "skipped, because the failures above stop every render."
    ))
  } else {
    render <- check(dr_check_render(fallback = fallback))
  }

  steps <- dr_bind_steps(steps)
  pdf <- if (is.null(render$pdf)) NA_character_ else render$pdf
  dr_show_summary(steps, pdf, fallback)
  invisible(list(steps = steps, pdf = pdf))
}

# The packages that `dr_zueridown()` needs before it can report anything
dr_check_bootstrap <- function(
  packages = "yaml",
  available = vapply(packages, requireNamespace, TRUE, quietly = TRUE)
) {
  missing <- packages[!available]
  if (length(missing) > 0) {
    stop(
      "`dr_zueridown()` needs the package",
      if (length(missing) > 1) "s",
      " ",
      paste(missing, collapse = " and "),
      ".\nInstall ",
      if (length(missing) > 1) "them" else "it",
      " with `install.packages(",
      dr_deparse(missing),
      ")` and restart R.",
      call. = FALSE
    )
  }
  invisible()
}

# `version` is the version of pandoc, or `NULL` if it is not available.
# rmarkdown 2.32 and later need pandoc 2.8.
dr_check_pandoc <- function(version = dr_pandoc_version(), required = "2.8") {
  hint <- paste(
    "Install pandoc from https://pandoc.org/installing.html,",
    "or work in RStudio or Positron, which come with it."
  )
  if (is.null(version)) {
    return(dr_result("pandoc", "failure", "not found.", hint))
  }
  details <- paste0("pandoc ", version)
  if (package_version(version) < required) {
    return(dr_result(
      "pandoc",
      "failure",
      paste0(details, ", but rmarkdown needs pandoc >= ", required, "."),
      hint
    ))
  }
  dr_result("pandoc", "ok", paste0(details, "."))
}

# `xelatex` is the XeLaTeX that the render uses, see `dr_find_xelatex()`,
# `version` the first line of its `--version`.
dr_check_latex <- function(
  xelatex = dr_find_xelatex(),
  version = dr_latex_version(xelatex$path)
) {
  if (!nzchar(xelatex$path)) {
    return(dr_result(
      "LaTeX",
      "failure",
      "XeLaTeX was not found.",
      paste(
        "Install TinyTeX with `install.packages(\"tinytex\")`",
        "and `tinytex::install_tinytex()`, and restart R."
      )
    ))
  }
  source <- if (xelatex$tinytex) "TinyTeX" else xelatex$path
  if (is.na(version) || !nzchar(version)) {
    return(dr_result(
      "LaTeX",
      "warning",
      paste0("XeLaTeX of ", source, " does not report its version."),
      "Check the TeX installation, e.g. with `xelatex --version` in a terminal."
    ))
  }
  dr_result("LaTeX", "ok", paste0(version, ", ", source, "."))
}

# Looks up the main font like the render does, see `resolve_fonts()`:
# the font of the option `<package>.mainfont`, if set,
# or the preferred font of `default.yaml`, or else the fallback font.
# `installed_font_names()` and `font_dirs()` are looked up as in the render.
# A font folder whose path LaTeX does not accept is a failure,
# because the render stops on it.
# The result has `fallback`, whether the render uses the fallback font.
dr_check_fonts <- function(
  defaults = yaml::read_yaml(indiedown_path("default.yaml")),
  mainfont = get_indiedown_option("mainfont"),
  font_path = get_indiedown_option("font_path")
) {
  preferred <- list(
    mainfont = defaults[["preferredmainfont"]],
    mainfontoptions = unlist(defaults[["preferredmainfontoptions"]])
  )
  faces <- font_faces(preferred$mainfont, preferred$mainfontoptions)
  names <- paste(faces, collapse = " and ")
  option <- indiedown_option_name("mainfont")

  resolved <- tryCatch(
    dr_resolve_fonts(defaults, mainfont, font_path),
    error = identity
  )
  if (inherits(resolved, "error")) {
    return(dr_error_result("Fonts", resolved))
  }
  # the bundled font with its options, not a font of the same name
  fallback <- identical(
    resolved$fonts,
    list(
      mainfont = defaults[["mainfont"]],
      mainfontoptions = unlist(defaults[["mainfontoptions"]])
    )
  )
  # fc-list runs at most once more, and only if needed
  delayedAssign("installed", installed_font_names())
  used <- if (fallback) "the bundled TeX Gyre Heros" else names

  if (!is.null(mainfont)) {
    # a font file, or a name without fc-list, is passed on unchecked
    unchecked <- is.null(resolved$message) &&
      identical(
        find_font(
          list(mainfont = mainfont),
          c(font_path, font_dirs()),
          unknown = "unchecked",
          engine = "xelatex",
          installed = installed
        ),
        "unchecked"
      )
    if (unchecked) {
      result <- dr_result(
        "Fonts",
        "warning",
        paste0(
          "\"",
          mainfont,
          "\" from the option `",
          option,
          "` is used unchecked, instead of ",
          names,
          "."
        ),
        paste0(
          "If the test render fails, check the option `",
          option,
          "`."
        )
      )
    } else if (is.null(resolved$message)) {
      result <- dr_result(
        "Fonts",
        "ok",
        paste0(
          "\"",
          mainfont,
          "\" from the option `",
          option,
          "`, instead of ",
          names,
          "."
        )
      )
    } else {
      result <- dr_result(
        "Fonts",
        "warning",
        paste0(
          "\"",
          mainfont,
          "\" from the option `",
          option,
          "` was not found, ",
          used,
          " is used instead."
        ),
        paste0(
          "Check the option `",
          option,
          "`, or install the font \"",
          mainfont,
          "\"."
        )
      )
    }
  } else if (!fallback) {
    path <- grep("^Path=", resolved$fonts$mainfontoptions, value = TRUE)
    where <- if (length(path) > 0) {
      paste0("as font files in ", sub("^Path=(.*)/$", "\\1", path[[1]]))
    } else {
      "installed"
    }
    result <- dr_result("Fonts", "ok", paste0(names, " ", where, "."))
  } else {
    dirs <- c(font_path, font_dirs())
    partly <- missing_faces(
      preferred,
      dirs,
      engine = "xelatex",
      installed = installed
    )
    result <- dr_result(
      "Fonts",
      "warning",
      paste0(
        names,
        " not found, ",
        used,
        " is used instead.",
        if (!is.null(partly)) paste0(" ", trimws(partly))
      ),
      paste0(
        "Install the font files ",
        paste0("\"", faces, "\"", collapse = " and "),
        " (.otf or .ttf) separately, see `?zueridown`.",
        if (is.null(installed)) {
          " fc-list is not available, so installed fonts are not found."
        }
      )
    )
  }
  result$fallback <- fallback
  result
}

# `resolve_fonts()` with its message, if any, instead of showing it.
# It shows a message once per session,
# so the messages shown so far are forgotten while it runs
# and remembered again afterwards, so that the next render shows the same.
dr_resolve_fonts <- function(defaults, mainfont, font_path) {
  shown <- as.list(font_messages, all.names = TRUE)
  rm(list = names(shown), envir = font_messages)
  on.exit({
    rm(list = ls(font_messages, all.names = TRUE), envir = font_messages)
    list2env(shown, font_messages)
  })

  message <- NULL
  fonts <- withCallingHandlers(
    resolve_fonts(
      list(),
      defaults,
      mainfont = mainfont,
      font_path = font_path,
      engine = "xelatex"
    ),
    indiedown_font_message = function(m) {
      message <<- conditionMessage(m)
      invokeRestart("muffleMessage")
    }
  )
  list(fonts = fonts, message = message)
}

# The path of the package folder must suit `default.yaml` for every render,
# and fontspec only if it loads the bundled fallback font from it,
# see `apply_default_yaml()`.
# `fallback` tells whether the render uses the fallback font.
dr_check_package_folder <- function(path = indiedown_path(), fallback = TRUE) {
  error <- tryCatch(check_yaml_path(path), error = identity)
  if (inherits(error, "error")) {
    return(dr_error_result("Package folder", error))
  }
  error <- tryCatch(
    check_tex_path(path, "package folder", "Install the package in a folder"),
    error = identity
  )
  if (inherits(error, "error")) {
    result <- dr_error_result("Package folder", error)
    if (!fallback) {
      result$status <- "warning"
      result$hint <- paste(
        result$hint,
        "Until then, documents render only with the font found above,",
        "not with the bundled TeX Gyre Heros."
      )
    }
    return(result)
  }
  dr_result("Package folder", "ok", paste0(path, "."))
}

# Renders a short document with the template into a new folder in `dir`.
# `fallback` tells whether the render uses the fallback font.
# The message about a missing font is not shown, the font step reports it,
# and it is not recorded as shown, so that the next render shows it.
dr_check_render <- function(
  fallback = FALSE,
  mainfont = get_indiedown_option("mainfont"),
  dir = tempfile("dr_zueridown-")
) {
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)
  input <- file.path(dir, "dr_zueridown.Rmd")
  writeLines(enc2utf8(dr_test_document()), input, useBytes = TRUE)

  shown <- ls(font_messages, all.names = TRUE)
  on.exit(rm(
    list = setdiff(ls(font_messages, all.names = TRUE), shown),
    envir = font_messages
  ))

  if (dr_has_cli()) {
    cli::cli_progress_step("Rendering a test document")
  } else {
    dr_say("info", "Rendering a test document")
  }
  pdf <- tryCatch(
    withCallingHandlers(
      rmarkdown::render(
        input,
        output_dir = dir,
        quiet = TRUE,
        envir = new.env(parent = globalenv())
      ),
      indiedown_font_message = function(m) invokeRestart("muffleMessage")
    ),
    error = identity
  )
  if (dr_has_cli()) {
    cli::cli_progress_done(result = "clear")
  }

  if (inherits(pdf, "error")) {
    result <- dr_error_result("Test render", pdf, details = "failed: ")
    result$hint <- paste0(
      if (!is.null(mainfont)) {
        paste0(
          "Check the font \"",
          mainfont,
          "\" of the option `",
          indiedown_option_name("mainfont"),
          "`. "
        )
      },
      "See the messages above and the files in ",
      normalizePath(dir, "/"),
      "."
    )
    return(result)
  }
  result <- dr_result(
    "Test render",
    "ok",
    paste0(
      "PDF written",
      if (fallback) " with TeX Gyre Heros instead of the preferred font",
      "."
    )
  )
  result$pdf <- normalizePath(pdf, "/")
  result
}

dr_test_document <- function() {
  c(
    "---",
    "title: \"Testdokument\"",
    "subtitle: \"zueridown\"",
    "lang: de-DE",
    "output: zueridown::zueridown",
    "---",
    "",
    "```{r, echo = FALSE}",
    "zueridown::cd_footer(foot_text = \"zueridown | Testdokument\")",
    "zueridown::cd_page_title_box()",
    "```",
    "",
    "# Test",
    "",
    "Dieses Dokument hat `dr_zueridown()` mit zueridown erzeugt:",
    "Gr\u00fcezi Z\u00fcrich, **fett**.",
    ""
  )
}

# Results ----------------------------------------------------------------------

dr_result <- function(step, status, details, hint = NA_character_) {
  list(step = step, status = status, details = details, hint = hint)
}

# The message of the errors of `check_tex_path()` and others has the problem
# in its first line and what to do in the next ones
dr_error_result <- function(step, error, details = "") {
  lines <- strsplit(conditionMessage(error), "\n", fixed = TRUE)[[1]]
  lines <- lines[nzchar(lines)]
  hint <- if (length(lines) > 1) {
    paste(lines[-1], collapse = " ")
  } else {
    NA_character_
  }
  dr_result(step, "failure", paste0(details, lines[[1]]), hint)
}

dr_bind_steps <- function(steps) {
  data.frame(
    step = vapply(steps, `[[`, "", "step"),
    status = vapply(steps, `[[`, "", "status"),
    details = vapply(steps, `[[`, "", "details"),
    hint = vapply(steps, `[[`, "", "hint")
  )
}

# Output -----------------------------------------------------------------------

dr_show_step <- function(result) {
  dr_say(
    result$status,
    paste0(result$step, ": ", result$details),
    result$hint
  )
}

# The path of the PDF is a `file://` link with cli, see `?cli::links`
dr_show_summary <- function(
  steps,
  pdf,
  fallback = FALSE,
  mainfont = get_indiedown_option("mainfont")
) {
  if (any(steps$status %in% c("failure", "skipped"))) {
    dr_say("failure", "zueridown is not ready, see the failures above.")
    return(invisible())
  }
  if (fallback && !is.null(mainfont)) {
    dr_say(
      "warning",
      paste0(
        "zueridown works, but the font \"",
        mainfont,
        "\" of the option `",
        indiedown_option_name("mainfont"),
        "` was not found."
      )
    )
  } else if (fallback) {
    dr_say(
      "warning",
      "zueridown works, but the fonts must be installed for the corporate design."
    )
  } else if (any(steps$status == "warning")) {
    dr_say("warning", "zueridown works, but see the warnings above.")
  } else {
    dr_say("ok", "zueridown is ready.")
  }
  if (dr_has_cli()) {
    cli::cli_alert_info("Test document: {.file {pdf}}")
  } else {
    dr_say("info", paste0("Test document: ", pdf))
  }
}

# Shows a line with the mark of `status` and the `hint`, if any, below it:
# with cli if it is installed, or else as plain messages,
# with the status in brackets
dr_say <- function(status, text, hint = NA_character_) {
  marks <- c(ok = "v", warning = "!", failure = "x", skipped = "i", info = "i")
  if (length(status) != 1 || !status %in% names(marks)) {
    dr_abort(paste0("Unknown status \"", status, "\" of \"", text, "\"."))
  }
  if (dr_has_cli()) {
    lines <- text
    names(lines) <- marks[[status]]
    if (!is.na(hint)) {
      lines <- c(lines, " " = hint)
    }
    cli::cli_bullets(dr_escape(lines))
  } else {
    message("[", status, "] ", text)
    if (!is.na(hint)) {
      message("  ", hint)
    }
  }
}

# An error, internal by default, with cli if it is installed
dr_abort <- function(message, internal = TRUE) {
  if (dr_has_cli()) {
    cli::cli_abort(dr_escape(message), .internal = internal, call = NULL)
  }
  stop(message, call. = FALSE)
}

# cli is suggested, and 3.4.0 has the `{.file}` links;
# `cli::cli_abort()` needs rlang
dr_has_cli <- function() {
  version <- dr_cli_version()
  !is.null(version) &&
    version >= "3.4.0" &&
    requireNamespace("rlang", quietly = TRUE)
}

# The version of cli, or `NULL` if it is not installed
dr_cli_version <- function() {
  if (requireNamespace("cli", quietly = TRUE)) {
    utils::packageVersion("cli")
  }
}

# Braces in the text are not cli markup
dr_escape <- function(x) {
  gsub("}", "}}", gsub("{", "{{", x, fixed = TRUE), fixed = TRUE)
}

dr_deparse <- function(x) {
  x <- paste0("\"", x, "\"")
  if (length(x) == 1) x else paste0("c(", paste(x, collapse = ", "), ")")
}

# Inputs -----------------------------------------------------------------------

dr_pandoc_version <- function() {
  if (
    !requireNamespace("rmarkdown", quietly = TRUE) ||
      !rmarkdown::pandoc_available()
  ) {
    return(NULL)
  }
  format(rmarkdown::pandoc_version())
}

# The XeLaTeX that the render uses, as `path`, or `""` if there is none,
# and whether it belongs to TinyTeX, as `tinytex`.
# `tinytex::latexmk()`, which runs LaTeX for rmarkdown, puts the bin folder
# of the TeX installation of `tlmgr` first on the `PATH`,
# also of TinyTeX where it is not on the `PATH` of R,
# e.g. in R started from the macOS Dock or on Windows before a restart.
dr_find_xelatex <- function() {
  root <- ""
  if (requireNamespace("tinytex", quietly = TRUE)) {
    root <- tryCatch(tinytex::tinytex_root(error = FALSE), error = function(e) {
      ""
    })
  }
  if (nzchar(root)) {
    # the platform folder with tlmgr, as tinytex chooses it
    windows <- .Platform$OS.type == "windows"
    dirs <- list.files(file.path(root, "bin"), full.names = TRUE)
    tlmgr <- file.path(dirs, if (windows) "tlmgr.bat" else "tlmgr")
    dirs <- dirs[utils::file_test("-x", tlmgr)]
    xelatex <- file.path(dirs, if (windows) "xelatex.exe" else "xelatex")
    xelatex <- xelatex[utils::file_test("-x", xelatex)]
    if (length(xelatex) > 0) {
      return(list(path = xelatex[[1]], tinytex = dr_is_tinytex()))
    }
  }
  list(path = unname(Sys.which("xelatex")), tinytex = FALSE)
}

dr_latex_version <- function(xelatex) {
  if (!nzchar(xelatex)) {
    return(NA_character_)
  }
  out <- suppressWarnings(system2(
    xelatex,
    "--version",
    stdout = TRUE,
    stderr = FALSE
  ))
  out[1]
}

dr_is_tinytex <- function() {
  requireNamespace("tinytex", quietly = TRUE) && tinytex::is_tinytex()
}
