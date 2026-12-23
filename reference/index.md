# Package index

## Output format

The R Markdown PDF output format.

- [`zueridown-package`](https://statistikstadtzuerich.github.io/zueridown/reference/zueridown-package.md)
  : zueridown: Zurich-Themed RMarkdown Template
- [`zueridown()`](https://statistikstadtzuerich.github.io/zueridown/reference/zueridown.md)
  : zueridown PDF output format

## Installation check

Checks pandoc, LaTeX, and fonts, and renders a test document.

- [`dr_zueridown()`](https://statistikstadtzuerich.github.io/zueridown/reference/dr_zueridown.md)
  : Check the installation of zueridown

## Title and front matter pages

LaTeX pages placed before the main content.

- [`cd_page_title_box()`](https://statistikstadtzuerich.github.io/zueridown/reference/cd_page_title_box.md)
  : Title page with a colored box
- [`cd_page_title_photo()`](https://statistikstadtzuerich.github.io/zueridown/reference/cd_page_title_photo.md)
  : Title page with a photo
- [`cd_page_impressum()`](https://statistikstadtzuerich.github.io/zueridown/reference/cd_page_impressum.md)
  : Impressum page
- [`cd_page_table_of_contents()`](https://statistikstadtzuerich.github.io/zueridown/reference/cd_page_table_of_contents.md)
  : Table of contents page

## Back matter pages

LaTeX pages placed after the main content.

- [`cd_page_glossary()`](https://statistikstadtzuerich.github.io/zueridown/reference/cd_page_glossary.md)
  : Glossary page
- [`cd_page_table_of_figures()`](https://statistikstadtzuerich.github.io/zueridown/reference/cd_page_table_of_figures.md)
  : List of figures
- [`cd_page_list_of_tables()`](https://statistikstadtzuerich.github.io/zueridown/reference/cd_page_list_of_tables.md)
  : List of tables
- [`cd_last_page()`](https://statistikstadtzuerich.github.io/zueridown/reference/cd_last_page.md)
  : Last page with a link and QR code or arrow

## Content helpers

Helpers for captions, paragraphs, tables, footers, colors, and dates.

- [`cd_caption_subcaption()`](https://statistikstadtzuerich.github.io/zueridown/reference/cd_caption_subcaption.md)
  : Plot/table title and subtitle

- [`cd_big_paragraph()`](https://statistikstadtzuerich.github.io/zueridown/reference/cd_big_paragraph.md)
  : Lead paragraph

- [`cd_footer()`](https://statistikstadtzuerich.github.io/zueridown/reference/cd_footer.md)
  : Create Footer

- [`full_width_tabular()`](https://statistikstadtzuerich.github.io/zueridown/reference/full_width_tabular.md)
  :

  Convert a kable table to a full-width `tabularx`

- [`cd_color_palette()`](https://statistikstadtzuerich.github.io/zueridown/reference/cd_color_palette.md)
  : Color Palettes

- [`cd_format_date()`](https://statistikstadtzuerich.github.io/zueridown/reference/cd_format_date.md)
  : Format a date for the title page

## Chunk setup

Default knitr chunk options.

- [`cd_knit_chunk_opts()`](https://statistikstadtzuerich.github.io/zueridown/reference/cd_knit_chunk_opts.md)
  : Set knitr chunk options for zueridown documents

## Template engine internals (indiedown)

Functions mirrored from the indiedown template engine that power the
output format.

- [`default()`](https://statistikstadtzuerich.github.io/zueridown/reference/default.md)
  : Set Default Value
- [`indiedown_glue()`](https://statistikstadtzuerich.github.io/zueridown/reference/indiedown_glue.md)
  : Glue LaTeX Code for Use in R Markdown
- [`indiedown_path()`](https://statistikstadtzuerich.github.io/zueridown/reference/indiedown_path.md)
  [`indiedown_path_tex()`](https://statistikstadtzuerich.github.io/zueridown/reference/indiedown_path.md)
  : Path helpers
- [`indiedown_pdf_document_with_asset()`](https://statistikstadtzuerich.github.io/zueridown/reference/indiedown_pdf_document_with_asset.md)
  : R Markdown output format backed by indiedown assets
