#' Format a date for the title page
#'
#' Formats a date according to the document language: a German long date
#' (e.g. `1. Januar 2024`) for German, otherwise an English long date.
#'
#' @param date A `Date` (or object coercible by [format()]).
#' @param lang Language code. Defaults to the document's `lang` metadata field,
#'   falling back to `"de_CH"`. German is used for `"german"`, `"de-DE"` and
#'   `"de-CH"`, also spelled with an underscore as in `"de_CH"`;
#'   any other value yields the English format.
#'
#' @return A formatted date string.
#'
#' @export
cd_format_date <- function(
  date,
  lang = default(rmarkdown::metadata$lang, "de_CH")
) {
  if (gsub("_", "-", lang, fixed = TRUE) %in% c("german", "de-DE", "de-CH")) {
    format_date_de(date)
  } else {
    withr::with_locale(c("LC_TIME" = "en_US"), format(date, "%B %e, %Y"))
  }
}

# German month names.
# "M\u00e4rz" is built from its code points by `intToUtf8()`,
# which keeps the source ASCII (air turns `\u` escapes into literals)
# and marks the string as UTF-8 in any locale.
months_de <- c(
  "Januar",
  "Februar",
  intToUtf8(c(0x4d, 0xe4, 0x72, 0x7a)),
  "April",
  "Mai",
  "Juni",
  "Juli",
  "August",
  "September",
  "Oktober",
  "November",
  "Dezember"
)

# Formats `date` as a German long date, e.g. `1. Januar 2026`,
# without a locale: the numeric fields of `format()` do not depend on one,
# and the month names come from `months_de`.
# The parts are joined as code points rather than with `paste0()`,
# which would drop the UTF-8 mark in a locale that cannot represent "M\u00e4rz".
# Missing dates give `NA`.
format_date_de <- function(date) {
  day <- as.integer(format(date, "%d"))
  month <- as.integer(format(date, "%m"))
  year <- format(date, "%Y")
  vapply(
    seq_along(day),
    function(i) {
      if (is.na(day[[i]])) {
        return(NA_character_)
      }
      intToUtf8(c(
        utf8ToInt(paste0(day[[i]], ". ")),
        utf8ToInt(months_de[[month[[i]]]]),
        utf8ToInt(paste0(" ", year[[i]]))
      ))
    },
    character(1)
  )
}
