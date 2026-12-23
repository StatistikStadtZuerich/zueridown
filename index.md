# zueridown R Markdown template ![Hexagon logo for zueridown R package](reference/figures/Hexagon_zueridown_official.png)

`zueridown` makes it easy to generate customized R Markdown PDF
documents that follow the corporate design of the [city of
Zurich](https://www.stadt-zuerich.ch/cd/de/index.html). It is based on
the CRAN package [indiedown](https://cynkra.github.io/indiedown/), which
lays down the framework for customization.

## Installation

### Install tinytex

To create a PDF document using `zueridown` you need some `LaTeX`
packages. To install those packages you can install `tinytex` using the
following lines of code in R:

``` r

install.packages('tinytex')
tinytex::install_tinytex()
# to uninstall TinyTeX, run tinytex::uninstall_tinytex()
```

`tinytex` automatically will install all packages needed for
`zueridown`. However, if you get an error due to some missing package,
you can use the following helper functions:

``` r

library(tinytex)
tlmgr_install('psnfss') # install the psnfss package
tlmgr_update()
```

But if you still have some trouble, it is better to use:

``` r

tinytex::reinstall_tinytex()
```

You can find more information on `tinytex` here:
<https://yihui.org/tinytex/>

### Install zueridown

#### Install from GitHub

Install the package from GitHub with pak:

``` r

pak::pak("StatistikStadtZuerich/zueridown")
```

Or with remotes:

``` r

remotes::install_github("StatistikStadtZuerich/zueridown")
```

#### Install from GitLab

The package can also be directly installed from here with the
appropriate git credentials. If you are already cloning repositories
from GitLab, you can simply run:

``` r

remotes::install_git(
  "https://cmp-sdlc.stzh.ch/OE-7035/ssz-da/libraries/zueriverse/zueridown.git"
)
```

Otherwise you need to create a personal access token in your settings,
and use this as a password, together with your GitLab username.

### Fonts

`zueridown` uses Helvetica Neue LT Pro, the font of the corporate
design, if it is installed on your computer: 65 Medium as regular and 85
Heavy as bold. The font is licensed and does not ship with the package.
It is enough to install it for the current user, for example in Settings
\> Personalization \> Fonts on Windows. If you cannot install fonts,
copy the font files, named like `HelveticaNeueLTPro-Md.otf` or `.ttf`,
to a folder and set `options(zueridown.font_path = "<folder>")`, for
example in `.Rprofile`.

### Check the installation

[`dr_zueridown()`](https://statistikstadtzuerich.github.io/zueridown/reference/dr_zueridown.md)
checks the installation step by step, including the fonts, and renders a
test document:

``` r

library(zueridown)
dr_zueridown()
```

With the fonts installed, the output looks like this:

``` text
> library(zueridown)
> dr_zueridown()
✔ pandoc: pandoc 3.10.2.
✔ LaTeX: XeTeX 3.141592653-2.6-0.999998 (TeX Live 2026), TinyTeX.
✔ Fonts: HelveticaNeueLTPro-Md and HelveticaNeueLTPro-Hv installed.
✔ Package folder: <library>/zueridown/indiedown.
✔ Test render: PDF written.
✔ zueridown is ready.
ℹ Test document: /tmp/RtmpXXXXXX/dr_zueridown-XXXXXXXXXXXX/dr_zueridown.pdf
```

## Basic Template

After installation, a new R Markdown template is available in R Studio.
To open, use `File`, `New File`, `R Markdown`.

![Screenshot showing how to open new markdown file with File, New File,
R Markdown](reference/figures/file_new_file.png)

Screenshot showing how to open new markdown file with File, New File, R
Markdown

Click `From Template` and select one of the templates:

- `zueridown document with glossary and without Bibliography`.
- `zueridown document with bibliography and glossary`.
- `zueridown document with bibliography and without glossary`
- `zueridown document without glossary and bibliography`
- `zueridown two-column document with graphics`

![Screenshot showing dialoge to select form template and then choose a
zueridown template](reference/figures/zueridown_tplt.png)

Screenshot showing dialoge to select form template and then choose a
zueridown template

After saving the file on your computer, you can use the `Knit` button to
produce a basic PDF document based on this template.

![Screenshot showing the RStudio knit button to create the
pdf](reference/figures/knit.png)

Screenshot showing the RStudio knit button to create the pdf

## Version

To check your version of `zueridown`, run:

``` r

packageVersion("zueridown")
```

## Using other packages from the zueriverse

More zueri-specific packages are available on github:
[`zueritheme`](https://github.com/StatistikStadtZuerich/zueritheme)
provides a ggplot-theme that is styled according to the city’s CI/CD,
[`zuericolors`](https://github.com/StatistikStadtZuerich/zuericolors)
provides the CI/CD colors, and
[`zuericssstyle`](https://github.com/StatistikStadtZuerich/zuericssstyle)
has css for styling other types of documents such as html.

`zueritheme`, `zuericolors` and `kableExtra` are installed with
`zueridown`.

## FAQ and Troubleshooting

### How to implement Parameterized reports?

You can use [parameters in R Markdown
reports](https://bookdown.org/yihui/rmarkdown/params-declare.html) using
the `zueridown` template. However, two relevant conditions take place.

First, it is not possible to include in the YAML r calls like
`r params$country`. Therefore, if your document has a title or a
subtitle using a parameter, you should use the `title` and/or `subtitle`
parameters in the function
[`cd_page_title_box()`](https://statistikstadtzuerich.github.io/zueridown/reference/cd_page_title_box.md)
or
[`cd_page_title_photo()`](https://statistikstadtzuerich.github.io/zueridown/reference/cd_page_title_photo.md)
accordingly, for instance:

``` r

cd_page_title_box(
  title = paste0(
    "Stadt Zürich: Auswertung",
    params$country,
    "verkehrszählstelle",
    params$Name
  ),
  title_size = "40pt",
  color_palette = cd_color_palette("palette1"),
)
```

Second, you should use the `zueridown` output format to render the
parameterized report. Consequently, after creating a `zueridown`
template (for instance: `"report.Rmd"`) use the option `output_format`
as in the following example:

``` r

rmarkdown::render(
  input = "report.Rmd",
  output_format = zueridown::zueridown(),
  output_file = "Country_1_report.pdf",
  params = list(country = "Switzerland", Name = "name_1")
)
```

### How to implement full width tables?

The option `full_width = T` in `kableExtra` uses the `tabu LaTeX`
package, but this package has some problems with colors and other
functionalities. To solve this `zueridown` has the function
[`full_width_tabular()`](https://statistikstadtzuerich.github.io/zueridown/reference/full_width_tabular.md).
The function changes the `LaTeX` package `tabu` for `tabularx`. To use
it properly follow next steps:

1.  specify the chunk options:
    ```` ```{r, out.width = "\\textwidth", results='asis', warning=FALSE} ````.
2.  Set in the code of the table `full_width = T`
3.  Add the function
    [`full_width_tabular()`](https://statistikstadtzuerich.github.io/zueridown/reference/full_width_tabular.md)
    at the end of the code table.

**Example**

```` rmarkdown

```{r tab1, out.width = "\\textwidth", results='asis', warning=FALSE}
kableExtra::kable(
  head(iris),
  col.names = gsub("[.]", " ", names(iris)),
  table.env = 'table',
  caption = "\\textbf{Titel der Tabelle} \\newline Untertitel der Tabelle",
  booktabs = T
) %>%
  kable_styling(
    font_size = 9,
    full_width = T,
    latex_options = "HOLD_position"
  ) %>%
  row_spec(0, bold = TRUE) %>%
  row_spec(2, background = "red") %>%
  full_width_tabular()
```
````

## Issues with Hyphenation or text beyond the margins

If the document does not have proper hyphenation in any line, or there
are some texts which extend beyond the margin of the page, i.e. if the
document looks like:

![Screenshot of pdf with text going beyond the
margins](reference/figures/no_hyphen.png)

Screenshot of pdf with text going beyond the margins

Use the commands from the `tinytex` package to install or update the
`babel-german` and `hypehn-german LaTeX` packages:

- `tinytex::tlmgr_install ("babel-german")`
- `tinytex::tlmgr_install ("hyphen-german")`.

Afterwards your text should contain proper hyphenation, for instance:

![Screenshot of pdf with proper
hyphenation](reference/figures/hyphen.png)

Screenshot of pdf with proper hyphenation

## Getting help

If you encounter a bug, please open an issue or contact
<statistik@zuerich.ch>.
