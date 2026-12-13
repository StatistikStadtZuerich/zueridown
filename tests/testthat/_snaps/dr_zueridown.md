# the summary names the main font of the option if it is missing

    Code
      dr_show_summary(steps, "/tmp/x.pdf", fallback = TRUE, mainfont = "Missing Sans")
    Message
      ! zueridown works, but the font "Missing Sans" of the option
        `zueridown.mainfont` was not found.
      i Test document: '/tmp/x.pdf'
    Code
      dr_show_summary(steps, "/tmp/x.pdf", fallback = TRUE, mainfont = NULL)
    Message
      ! zueridown works, but the fonts must be installed for the corporate design.
      i Test document: '/tmp/x.pdf'

# a failing step shows what to do

    Code
      dr_show_step(dr_result("R", "ok", "R 4.5.3."))
    Message
      v R: R 4.5.3.
    Code
      dr_show_step(dr_result("Fonts", "warning", "not found.", "Install {them}."))
    Message
      ! Fonts: not found.
        Install {them}.
    Code
      dr_show_step(dr_result("LaTeX", "failure", "not found.", "Install TinyTeX."))
    Message
      x LaTeX: not found.
        Install TinyTeX.
    Code
      dr_show_step(dr_result("Test render", "skipped", "skipped."))
    Message
      i Test render: skipped.

# dr_zueridown() links to the PDF if all is good

    Code
      res <- dr_zueridown()
    Message
      v pandoc: pandoc 3.10.2.
      v LaTeX: XeTeX 3.14 (TeX Live 2026), TinyTeX.
      v Fonts: the fonts.
      v Package folder: /library/zueridown/indiedown.
      v Test render: PDF written.
      v zueridown is ready.
      i Test document: '/tmp/dr_zueridown-1/dr_zueridown.pdf'

# dr_zueridown() renders without the fonts and asks to install them

    Code
      res <- dr_zueridown()
    Message
      v pandoc: pandoc 3.10.2.
      v LaTeX: XeTeX 3.14 (TeX Live 2026), TinyTeX.
      ! Fonts: the fonts.
        Install the font files.
      v Package folder: /library/zueridown/indiedown.
      v Test render: PDF written.
      ! zueridown works, but the fonts must be installed for the corporate design.
      i Test document: '/tmp/dr_zueridown-1/dr_zueridown.pdf'

# without cli, dr_zueridown() shows plain messages

    Code
      res <- dr_zueridown()
    Message
      [ok] pandoc: pandoc 3.10.2.
      [ok] LaTeX: XeTeX 3.14 (TeX Live 2026), TinyTeX.
      [warning] Fonts: the fonts.
        Install the font files.
      [ok] Package folder: /library/zueridown/indiedown.
      [ok] Test render: PDF written.
      [warning] zueridown works, but the fonts must be installed for the corporate design.
      [info] Test document: /tmp/dr_zueridown-1/dr_zueridown.pdf

# dr_zueridown() skips the test render after a failure

    Code
      res <- dr_zueridown()
    Message
      v pandoc: pandoc 3.10.2.
      x LaTeX: XeLaTeX was not found.
        Install TinyTeX.
      v Fonts: the fonts.
      v Package folder: /library/zueridown/indiedown.
      i Test render: skipped, because the failures above stop every render.
      x zueridown is not ready, see the failures above.

# dr_zueridown() renders a PDF without the fonts

    Code
      res <- only_cli_messages(dr_zueridown())
    Message
      v pandoc: pandoc <version>.
      v LaTeX: <version>
      ! Fonts: HelveticaNeueLTPro-Md and HelveticaNeueLTPro-Hv not found, the bundled TeX Gyre Heros is used instead.
        Install the font files "HelveticaNeueLTPro-Md" and "HelveticaNeueLTPro-Hv" (.otf or .ttf) separately, see `?zueridown`.
      v Package folder: <path>
      i Rendering a test document
      v Test render: PDF written with TeX Gyre Heros instead of the preferred font.
      ! zueridown works, but the fonts must be installed for the corporate design.
      i Test document: '<tempdir>/dr_zueridown.pdf'

