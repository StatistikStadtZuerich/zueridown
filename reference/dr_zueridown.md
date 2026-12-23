# Check the installation of zueridown

`dr_zueridown()` checks step by step what zueridown needs to create a
PDF, and prints one line for each step, with what to do if the step is
not ok:

## Usage

``` r
dr_zueridown()
```

## Value

A list, invisibly, with the elements:

- `steps`: a data frame with one row for each step and the columns
  `step`, `status` (`"ok"`, `"warning"`, `"failure"` or `"skipped"`),
  `details` and `hint`, which says what to do if the status is not ok
  and is `NA` otherwise;

- `pdf`: the path of the PDF of the test render, or `NA` if none was
  written.

## Details

1.  pandoc;

2.  the LaTeX engine XeLaTeX, from TinyTeX or another TeX installation;

3.  the main font: Helvetica Neue LT Pro, whose font files
    `HelveticaNeueLTPro-Md` and `HelveticaNeueLTPro-Hv` must be
    installed separately, or the font of the option
    `zueridown.mainfont`, see
    [`zueridown()`](https://statistikstadtzuerich.github.io/zueridown/reference/zueridown.md);

4.  the folder of the package, whose path LaTeX must accept;

5.  a test render of a short document with the template into a new
    folder in [`tempdir()`](https://rdrr.io/r/base/tempfile.html).

The test render also runs without the font, with the bundled TeX Gyre
Heros instead, but not after a failure that stops every render, such as
a missing pandoc or LaTeX. It can take a minute, more if TinyTeX
installs missing LaTeX packages. Finally, `dr_zueridown()` prints the
path of the PDF. With the package cli installed, the output has symbols
and colors, and the path is a clickable link where the console supports
links, e.g. in RStudio and Positron, and plain text otherwise.

## Examples

``` r
if (FALSE) { # interactive()
dr_zueridown()
}
```
