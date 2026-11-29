# cd_page_title_box() writes the title page with a box

    Code
      show_markup(cd_page_title_box(title = "Report Title", subtitle = "Subtitle",
        date = "January 1, 2026", subtitle_below = "Below the subtitle"))
    Output
      \thispagestyle{empty}
      
      \definecolor{title_page_background_color}{HTML}{F2F6F9}
      \definecolor{title_page_color}{HTML}{293380}
      \definecolor{title_box_color}{HTML}{BCE3F4}
      \definecolor{text_color_blue}{HTML}{293380}
      \definecolor{banner}{HTML}{293380}
      
      \vspace*{-3.7cm}
      \tcbset{nobeforeafter, left skip = -13mm, right skip = -13mm}
      \begin{tcolorbox}[bicolor,sidebyside,left=0mm,top=0mm,right=0mm,bottom=0mm,
                  height=24mm,
                  sharp corners,boxrule=0pt,colback=white,
                  colbacklower=banner]
      \vspace*{5mm}            
      \hspace*{8mm}\includegraphics[height=10mm]{<zueridown>/indiedown/res/logo_stzh_ssz_cmyk_blau_print_a3_a4_a5.pdf}
      \tcblower
      
      \end{tcolorbox}
      
      
      \newpagecolor{title_page_background_color}
      
      \vspace*{-0.7cm}
      
      \hspace*{14mm}\begin{minipage}[t][10cm][c]{0.80\textwidth}
      \noindent
      \begin{flushleft}
      \textbf{\color{title_page_color}{\fontsize{25pt}{40pt}\selectfont Subtitle}}\par
      \vspace*{0.2cm}
      \begin{spacing}{3.5}
      \textbf{\color{title_page_color}{{\fontsize{40pt}{80pt}\selectfont Report Title }}}\par
      \end{spacing}
      \vspace*{0.2cm}
      \textbf{\color{title_page_color}{\fontsize{20pt}{40pt}\selectfont Below the subtitle}}
      \end{flushleft}
      \end{minipage}
      
      \tikz[remember picture, overlay] \fill[title_box_color] (current page.south west) rectangle ++(\paperwidth,16.79cm);
      
      \clearpage
      \restorepagecolor

---

    Code
      show_markup(cd_page_title_box(title = "Report Title", subtitle = "Subtitle",
        date = "January 1, 2026", color_palette = cd_color_palette(
          "palette_contrast1"), title_size = "30pt", subtitle_size = "20pt",
        subtitle_below_size = "15pt"))
    Output
      \thispagestyle{empty}
      
      \definecolor{title_page_background_color}{HTML}{E8404C}
      \definecolor{title_page_color}{HTML}{FFFFFF}
      \definecolor{title_box_color}{HTML}{00185A}
      \definecolor{text_color_blue}{HTML}{293380}
      \definecolor{banner}{HTML}{64C04F}
      
      \vspace*{-3.7cm}
      \tcbset{nobeforeafter, left skip = -13mm, right skip = -13mm}
      \begin{tcolorbox}[bicolor,sidebyside,left=0mm,top=0mm,right=0mm,bottom=0mm,
                  height=24mm,
                  sharp corners,boxrule=0pt,colback=white,
                  colbacklower=banner]
      \vspace*{5mm}            
      \hspace*{8mm}\includegraphics[height=10mm]{<zueridown>/indiedown/res/logo_stzh_ssz_cmyk_blau_print_a3_a4_a5.pdf}
      \tcblower
      
      \end{tcolorbox}
      
      
      \newpagecolor{title_page_background_color}
      
      \vspace*{-0.7cm}
      
      \hspace*{14mm}\begin{minipage}[t][10cm][c]{0.80\textwidth}
      \noindent
      \begin{flushleft}
      \textbf{\color{title_page_color}{\fontsize{20pt}{40pt}\selectfont Subtitle}}\par
      \vspace*{0.2cm}
      \begin{spacing}{3.5}
      \textbf{\color{title_page_color}{{\fontsize{30pt}{80pt}\selectfont Report Title }}}\par
      \end{spacing}
      \vspace*{0.2cm}
      \textbf{\color{title_page_color}{\fontsize{15pt}{40pt}\selectfont }}
      \end{flushleft}
      \end{minipage}
      
      \tikz[remember picture, overlay] \fill[title_box_color] (current page.south west) rectangle ++(\paperwidth,16.79cm);
      
      \clearpage
      \restorepagecolor

# cd_page_title_photo() writes the title page with a photo

    Code
      show_markup(cd_page_title_photo(title = "Report Title", subtitle = "Subtitle",
        date = "January 1, 2026", subtitle_below = "Below the subtitle"))
    Output
      \thispagestyle{empty}
      \definecolor{title_page_background_color}{HTML}{F2F6F9}
      \definecolor{title_page_color}{HTML}{293380}
      \definecolor{text_color_blue}{HTML}{293380}
      \definecolor{banner}{HTML}{293380}
      
      \vspace*{-3.7cm}
      \tcbset{nobeforeafter, left skip = -13mm, right skip = -13mm}
      \begin{tcolorbox}[bicolor,sidebyside,left=0mm,top=0mm,right=0mm,bottom=0mm,
                  height=24mm,
                  sharp corners,boxrule=0pt,colback=white,
                  colbacklower=banner]
      \vspace*{5mm}            
      \hspace*{8mm}\includegraphics[height=10mm]{<zueridown>/indiedown/res/logo_stzh_ssz_cmyk_blau_print_a3_a4_a5.pdf}
      \tcblower
      
      \end{tcolorbox}
      
      \newpagecolor{title_page_background_color}
      
      \begin{minipage}[t][\textheight]{\textwidth}
        \noindent
      \hspace*{14mm}\begin{minipage}[t][11.2cm][c]{0.80\textwidth}
          \begin{flushleft}
            \null\vspace*{\fill}
            \textbf{\color{title_page_color}{\fontsize{25pt}{40pt}\selectfont Subtitle}}\par
            \vspace*{0.2cm}
           \begin{spacing}{3.5}
            \textbf{\color{title_page_color}{{\fontsize{40pt}{80pt}\selectfont Report Title }}}\par
           \end{spacing}
            \vspace*{0.2cm}
            \textbf{\color{title_page_color}{\fontsize{25pt}{40pt}\selectfont Below the subtitle}}
            \vspace*{\fill}
          \end{flushleft}
      \end{minipage}
         
      \begin{minipage}[b][16.8cm][t]{\textwidth}
         \begin{tikzpicture}[remember picture,overlay]
          \node[anchor=south west,xshift=-1.45cm,yshift=-2.95cm] at (current page text area.south west) {\includegraphics[width=\paperwidth]{<zueridown>/example/Sechselaeuteplatz.jpg}};
         \end{tikzpicture}
         \vspace{0.75in}
      \end{minipage}
      
      \end{minipage}
      \clearpage
      \restorepagecolor

# cd_page_impressum() writes the impressum

    Code
      show_markup(cd_page_impressum(subtitle = "Subtitle", department = "Department",
        address = "Street 1, 8000 Zurich", tel = "+41 00 000 00 00", email = "info@example.com",
        web = "example.com", date = "January 1, 2026", authors = "Author One, Author Two",
        credit = "Photo credit"))
    Output
      \thispagestyle{empty}
      \vspace*{0cm}
       \begin{minipage}[b][.25\textheight]{.5\textwidth}
       \begin{flushleft}
       \begingroup\fontsize{10}{12}\selectfont
         \vfill
         \textbf{Subtitle} \par
         \vspace*{0.5cm}
         \textbf{Herausgeberin} \par
           {Stadt Zürich} \par
           {Department} \par
           {Street 1, 8000 Zurich} \par
           {T: +41 00 000 00 00} \par
           {\color{text_color_blue}\href{mailto:info@example.com}{info@example.com}} \par
           {\color{text_color_blue}\href{https://www.example.com}{example.com}} \par
         \vspace*{0.8cm}{January 1, 2026} \par
         \vspace*{1.8cm}
         \vspace*{\fill}\textbf{Redaktionelle Bearbeitung} \par
           Author One, Author Two \par
         \vspace*{0.5cm}
         \vspace*{\fill}\textbf{Bild} \par
           {Photo credit} \par
       \endgroup{}
       \end{flushleft}
       \end{minipage}
       \clearpage

---

    Code
      show_markup(cd_page_impressum(subtitle = "Subtitle", date = "January 1, 2026",
        photo = FALSE, space = "1cm"))
    Output
      \thispagestyle{empty}
      \vspace*{1cm}
       \begin{minipage}[b][.25\textheight]{.5\textwidth}
       \begin{flushleft}
       \begingroup\fontsize{10}{12}\selectfont
         \vfill
         \textbf{Subtitle} \par
         \vspace*{0.5cm}
         \textbf{Herausgeberin} \par
           {Stadt Zürich} \par
           {[department]} \par
           {[address]} \par
           {T: [tel]} \par
           {\color{text_color_blue}\href{mailto:[email]}{[email]}} \par
           {\color{text_color_blue}\href{https://www.[web]}{[web]}} \par
         \vspace*{0.8cm}{January 1, 2026} \par
         \vspace*{1.8cm}
         \vspace*{\fill}\textbf{Redaktionelle Bearbeitung} \par
           [authors] \par
         \vspace*{-3.5cm}
         \vspace*{\fill}\textbf{} \par
           {} \par
       \endgroup{}
       \end{flushleft}
       \end{minipage}
       \clearpage

# cd_last_page() writes the last page

    Code
      show_markup(cd_last_page(department = "Department", address = "Street 1, 8000 Zurich",
        tel = "+41 00 000 00 00"))
    Output
      \thispagestyle{empty}
      \definecolor{last_page_background_color}{HTML}{293380}
      \definecolor{last_page_text_color}{HTML}{97B4DF}
      \definecolor{last_page_link_color}{HTML}{DBEACB}
      
      \newpagecolor{last_page_background_color}
      
      \hspace*{10mm}\begin{minipage}[c][100mm]{0.75\textwidth}
        \begin{flushleft}
      	  \begin{minipage}[t]{0.5\textwidth}
      		\linespread{0.75}
      	 	\vspace*{20.71mm}{\Large\bfseries\color{last_page_text_color}{Mehr Zahlen und Fakten  finden Sie unter}} \newline
      		\Large\bfseries\color{last_page_link_color}\href{https://www.stadt-zuerich.ch/statistik}{stadt-zuerich.ch} \newline
      		\end{minipage}
      		\begin{minipage}[t]{0.3\textwidth}
      			\begin{flushright}
      			\vspace*{21.71mm}{\includegraphics[width=25mm]{<zueridown>/indiedown/res/arrow.png}}
      			\end{flushright}
      		\end{minipage}
      	\end{flushleft}
      \end{minipage}
      \vfill
      \hspace*{10mm}\begin{minipage}[b]{0.75\textwidth}
      	\begin{flushleft}
      		\color{last_page_text_color}{Stadt Zürich} \newline
      		\color{last_page_text_color}{Department} \newline
      		\color{last_page_text_color}{Street 1, 8000 Zurich} \newline
      		\color{last_page_text_color}{T: +41 00 000 00 00} \newline
      		\color{last_page_link_color}\href{https://www.stadt-zuerich.ch/statistik}{stadt-zuerich.ch}
        \end{flushleft}	
      \end{minipage}
      
      \clearpage
      \restorepagecolor

---

    Code
      show_markup(cd_last_page(color_palette = cd_color_palette("palette2"),
      arrow_qr = "qr"))
    Output
      \thispagestyle{empty}
      \definecolor{last_page_background_color}{HTML}{293380}
      \definecolor{last_page_text_color}{HTML}{97B4DF}
      \definecolor{last_page_link_color}{HTML}{DBEACB}
      
      \newpagecolor{last_page_background_color}
      
      \hspace*{10mm}\begin{minipage}[c][100mm]{0.75\textwidth}
        \begin{flushleft}
      	  \begin{minipage}[t]{0.5\textwidth}
      		\linespread{0.75}
      	 	\vspace*{20.71mm}{\Large\bfseries\color{last_page_text_color}{Mehr Zahlen und Fakten  finden Sie unter}} \newline
      		\Large\bfseries\color{last_page_link_color}\href{https://www.stadt-zuerich.ch/statistik}{stadt-zuerich.ch} \newline
      		\end{minipage}
      		\begin{minipage}[t]{0.3\textwidth}
      			\begin{flushright}
      			\vspace*{14.71mm}{\includegraphics[width=25mm]{<zueridown>/indiedown/res/Beispiel-QR-Code.png}}
      			\end{flushright}
      		\end{minipage}
      	\end{flushleft}
      \end{minipage}
      \vfill
      \hspace*{10mm}\begin{minipage}[b]{0.75\textwidth}
      	\begin{flushleft}
      		\color{last_page_text_color}{Stadt Zürich} \newline
      		\color{last_page_text_color}{[department]} \newline
      		\color{last_page_text_color}{[address]} \newline
      		\color{last_page_text_color}{T: [tel]} \newline
      		\color{last_page_link_color}\href{https://www.stadt-zuerich.ch/statistik}{stadt-zuerich.ch}
        \end{flushleft}	
      \end{minipage}
      
      \clearpage
      \restorepagecolor

# cd_footer() writes the page style with the footer

    Code
      show_markup(cd_footer("Statistik Stadt Zurich | Report"))
    Output
      \patchcmd{\chapter}{\thispagestyle{plain}}{\thispagestyle{fancy}}{}{}
      \pagestyle{fancy}
      \fancyhf{}
      \fancyfoot[RE,LO]{\small Statistik Stadt Zurich | Report}
      \fancyfoot[LE,RO]{\small \thepage}

---

    Code
      show_markup(cd_footer())
    Output
      \patchcmd{\chapter}{\thispagestyle{plain}}{\thispagestyle{fancy}}{}{}
      \pagestyle{fancy}
      \fancyhf{}
      \fancyfoot[RE,LO]{\small }
      \fancyfoot[LE,RO]{\small \thepage}

# cd_caption_subcaption() writes a caption with a subcaption

    Code
      show_markup(cd_caption_subcaption(caption = "The caption", subcaption = "The subcaption",
        label = "fig:label"))
    Output
      \caption{\textbf{The caption} \newline The subcaption}\label{fig:label}

# cd_big_paragraph() writes a big paragraph

    Code
      show_markup(cd_big_paragraph("A paragraph in big letters."))
    Output
      \begin{spacing}{1.6}
      \textcolor{text_color_blue}{\LARGE A paragraph in big letters.}
      \end{spacing}
      

# cd_page_table_of_contents() writes the table of contents

    Code
      show_markup(cd_page_table_of_contents())
    Output
      \definecolor{one_page_background_color}{HTML}{293380}
      \definecolor{text_color}{HTML}{FFFFFF}
      
      
      \addtocontents{toc}{\protect\pagestyle{empty}}
        \titlespacing{\chapter}{0pt}{-20pt}{40pt}
        \pagecolor{one_page_background_color}
        \color{text_color}
        \renewcommand{\contentsname}{Inhalt}
        \setcounter{secnumdepth}{2}
        \setcounter{tocdepth}{2}
        \cftsetindents{section}{0em}{4em}
        \cftsetindents{subsection}{0em}{6em}
        \cftsetindents{subsubsection}{0em}{6em}
        \renewcommand{\cftsecfont}{\fontsize{14}{30}\selectfont \bfseries}
        \renewcommand{\cftsubsecfont}{\fontsize{12}{30}\selectfont}
        \renewcommand{\cftsubsubsecfont}{\fontsize{12}{30}\selectfont}
        \renewcommand{\cftsecpagefont}{\fontsize{12}{30}\selectfont}
        \renewcommand{\cftsubsecpagefont}{\fontsize{12}{30}\selectfont}
        \renewcommand{\cftsubsubsecpagefont}{\fontsize{12}{30}\selectfont}
        \renewcommand{\cftsecdotsep}{\cftnodots}
        \renewcommand{\cftsubsecdotsep}{\cftnodots}
        \renewcommand{\cftsubsubsecdotsep}{\cftnodots}
        \renewcommand{\cftsecafterpnum}{\hspace*{0mm}\vskip15pt}
        \renewcommand{\cftsubsecafterpnum}{\hspace*{0mm}\vskip15pt}
        \renewcommand{\cftsubsubsecafterpnum}{\hspace*{0mm}\vskip15pt}
        \renewcommand{\cftdot}{}
        \newgeometry{twoside=false,footskip=10mm,top=1.7cm,bottom=1.7cm,left=1.3cm,right=6.3cm,includehead,includefoot}  
        \tableofcontents
        \pagestyle{empty}
        \newpage
        \clearpage
        \normalcolor
         \restorepagecolor
         \restoregeometry
        
      \pagestyle{fancy}
      
      \vspace{-3cm}

---

    Code
      show_markup(cd_page_table_of_contents(color_palette = cd_color_palette(
        "palette_intone4"), toc_depth = 3))
    Output
      \definecolor{one_page_background_color}{HTML}{293380}
      \definecolor{text_color}{HTML}{FFFFFF}
      
      
      \addtocontents{toc}{\protect\pagestyle{empty}}
        \titlespacing{\chapter}{0pt}{-20pt}{40pt}
        \pagecolor{one_page_background_color}
        \color{text_color}
        \renewcommand{\contentsname}{Inhalt}
        \setcounter{secnumdepth}{3}
        \setcounter{tocdepth}{3}
        \cftsetindents{section}{0em}{4em}
        \cftsetindents{subsection}{0em}{6em}
        \cftsetindents{subsubsection}{0em}{6em}
        \renewcommand{\cftsecfont}{\fontsize{14}{30}\selectfont \bfseries}
        \renewcommand{\cftsubsecfont}{\fontsize{12}{30}\selectfont}
        \renewcommand{\cftsubsubsecfont}{\fontsize{12}{30}\selectfont}
        \renewcommand{\cftsecpagefont}{\fontsize{12}{30}\selectfont}
        \renewcommand{\cftsubsecpagefont}{\fontsize{12}{30}\selectfont}
        \renewcommand{\cftsubsubsecpagefont}{\fontsize{12}{30}\selectfont}
        \renewcommand{\cftsecdotsep}{\cftnodots}
        \renewcommand{\cftsubsecdotsep}{\cftnodots}
        \renewcommand{\cftsubsubsecdotsep}{\cftnodots}
        \renewcommand{\cftsecafterpnum}{\hspace*{0mm}\vskip15pt}
        \renewcommand{\cftsubsecafterpnum}{\hspace*{0mm}\vskip15pt}
        \renewcommand{\cftsubsubsecafterpnum}{\hspace*{0mm}\vskip15pt}
        \renewcommand{\cftdot}{}
        \newgeometry{twoside=false,footskip=10mm,top=1.7cm,bottom=1.7cm,left=1.3cm,right=6.3cm,includehead,includefoot}  
        \tableofcontents
        \pagestyle{empty}
        \newpage
        \clearpage
        \normalcolor
         \restorepagecolor
         \restoregeometry
        
      \pagestyle{fancy}
      
      \vspace{-3cm}

# the pages of lists and the glossary are written

    Code
      show_markup(cd_page_table_of_figures())
    Output
      \renewcommand{\listfigurename}{Grafiken}
      \renewcommand{\cftfigafterpnum}{\hspace*{0mm}\vskip 15pt}
        \setlength{\cftfigindent}{0cm}
        \newgeometry{twoside=false,footskip=10mm,top=1.7cm,bottom=1.7cm,left=1.3cm,right=6.3cm,includehead,includefoot} 
        \listoffigures
        \clearpage
        \restoregeometry
        

---

    Code
      show_markup(cd_page_list_of_tables())
    Output
      \renewcommand{\listtablename}{Tabellen}
      \renewcommand{\cfttabdotsep}{\cftnodots}
      \renewcommand{\cfttabafterpnum}{\hspace*{0mm}\vskip 15pt}
      \setlength{\cfttabindent}{0cm}
      \newgeometry{twoside=false,footskip=10mm,top=1.7cm,bottom=1.7cm,left=1.3cm,right=6.3cm,includehead,includefoot} 
      \listoftables
      \clearpage
      \restoregeometry

---

    Code
      show_markup(cd_page_glossary())
    Output
      \begin{flushleft}
      \begin{multicols*}{2}
      \printnoidxglossary
      \end{multicols*}
      \end{flushleft}
      
      

# cd_color_palette() returns the colors of each palette

    Code
      str(lapply(setNames(nm = palettes), cd_color_palette))
    Output
      List of 14
       $ palette1         :List of 10
        ..$ banner                     : chr "293380"
        ..$ title_page_background_color: chr "F2F6F9"
        ..$ title_page_color           : chr "293380"
        ..$ one_page_background_color  : chr "293380"
        ..$ text_color                 : chr "FFFFFF"
        ..$ text_color_blue            : chr "293380"
        ..$ box_color                  : chr "BCE3F4"
        ..$ last_page_background_color : chr "293380"
        ..$ last_page_text_color       : chr "97B4DF"
        ..$ last_page_link_color       : chr "DBEACB"
       $ palette2         :List of 10
        ..$ banner                     : chr "70BD89"
        ..$ title_page_background_color: chr "293380"
        ..$ title_page_color           : chr "C1AED5"
        ..$ one_page_background_color  : chr "293380"
        ..$ text_color                 : chr "FFFFFF"
        ..$ text_color_blue            : chr "293380"
        ..$ box_color                  : chr "5DABDF"
        ..$ last_page_background_color : chr "293380"
        ..$ last_page_text_color       : chr "97B4DF"
        ..$ last_page_link_color       : chr "DBEACB"
       $ palette3         :List of 10
        ..$ banner                     : chr "F9F08C"
        ..$ title_page_background_color: chr "293380"
        ..$ title_page_color           : chr "F6A95F"
        ..$ one_page_background_color  : chr "293380"
        ..$ text_color                 : chr "FFFFFF"
        ..$ text_color_blue            : chr "293380"
        ..$ box_color                  : chr "F08785"
        ..$ last_page_background_color : chr "293380"
        ..$ last_page_text_color       : chr "97B4DF"
        ..$ last_page_link_color       : chr "DBEACB"
       $ palette_pastel1  :List of 10
        ..$ banner                     : chr "E93C85"
        ..$ title_page_background_color: chr "FFFAEA"
        ..$ title_page_color           : chr "293380"
        ..$ one_page_background_color  : chr "293380"
        ..$ text_color                 : chr "FFFFFF"
        ..$ text_color_blue            : chr "293380"
        ..$ box_color                  : chr "FFDF61"
        ..$ last_page_background_color : chr "293380"
        ..$ last_page_text_color       : chr "97B4DF"
        ..$ last_page_link_color       : chr "DBEACB"
       $ palette_pastel2  :List of 10
        ..$ banner                     : chr "FFEEB6"
        ..$ title_page_background_color: chr "FFFAEA"
        ..$ title_page_color           : chr "293380"
        ..$ one_page_background_color  : chr "293380"
        ..$ text_color                 : chr "FFFFFF"
        ..$ text_color_blue            : chr "293380"
        ..$ box_color                  : chr "EFF5FF"
        ..$ last_page_background_color : chr "293380"
        ..$ last_page_text_color       : chr "97B4DF"
        ..$ last_page_link_color       : chr "DBEACB"
       $ palette_pastel3  :List of 10
        ..$ banner                     : chr "0076AA"
        ..$ title_page_background_color: chr "DFFCFF"
        ..$ title_page_color           : chr "293380"
        ..$ one_page_background_color  : chr "293380"
        ..$ text_color                 : chr "FFFFFF"
        ..$ text_color_blue            : chr "293380"
        ..$ box_color                  : chr "DEB582"
        ..$ last_page_background_color : chr "293380"
        ..$ last_page_text_color       : chr "97B4DF"
        ..$ last_page_link_color       : chr "DBEACB"
       $ palette_intone1  :List of 10
        ..$ banner                     : chr "BC92FF"
        ..$ title_page_background_color: chr "E3D6FB"
        ..$ title_page_color           : chr "FFFFFF"
        ..$ one_page_background_color  : chr "293380"
        ..$ text_color                 : chr "FFFFFF"
        ..$ text_color_blue            : chr "293380"
        ..$ box_color                  : chr "7B4FB7"
        ..$ last_page_background_color : chr "293380"
        ..$ last_page_text_color       : chr "97B4DF"
        ..$ last_page_link_color       : chr "DBEACB"
       $ palette_intone2  :List of 10
        ..$ banner                     : chr "FAD7E0"
        ..$ title_page_background_color: chr "F99EC8"
        ..$ title_page_color           : chr "FFFFFF"
        ..$ one_page_background_color  : chr "293380"
        ..$ text_color                 : chr "FFFFFF"
        ..$ text_color_blue            : chr "293380"
        ..$ box_color                  : chr "E93C85"
        ..$ last_page_background_color : chr "293380"
        ..$ last_page_text_color       : chr "97B4DF"
        ..$ last_page_link_color       : chr "DBEACB"
       $ palette_intone3  :List of 10
        ..$ banner                     : chr "CFEED8"
        ..$ title_page_background_color: chr "65CD8C"
        ..$ title_page_color           : chr "FFFFFF"
        ..$ one_page_background_color  : chr "293380"
        ..$ text_color                 : chr "FFFFFF"
        ..$ text_color_blue            : chr "293380"
        ..$ box_color                  : chr "006831"
        ..$ last_page_background_color : chr "293380"
        ..$ last_page_text_color       : chr "97B4DF"
        ..$ last_page_link_color       : chr "DBEACB"
       $ palette_intone4  :List of 10
        ..$ banner                     : chr "003450"
        ..$ title_page_background_color: chr "88CFFF"
        ..$ title_page_color           : chr "FFFFFF"
        ..$ one_page_background_color  : chr "293380"
        ..$ text_color                 : chr "FFFFFF"
        ..$ text_color_blue            : chr "293380"
        ..$ box_color                  : chr "004D76"
        ..$ last_page_background_color : chr "293380"
        ..$ last_page_text_color       : chr "97B4DF"
        ..$ last_page_link_color       : chr "DBEACB"
       $ palette_intone5  :List of 10
        ..$ banner                     : chr "FFFEC9"
        ..$ title_page_background_color: chr "F1D900"
        ..$ title_page_color           : chr "FFFFFF"
        ..$ one_page_background_color  : chr "293380"
        ..$ text_color                 : chr "FFFFFF"
        ..$ text_color_blue            : chr "293380"
        ..$ box_color                  : chr "FDE828"
        ..$ last_page_background_color : chr "293380"
        ..$ last_page_text_color       : chr "97B4DF"
        ..$ last_page_link_color       : chr "DBEACB"
       $ palette_contrast1:List of 10
        ..$ banner                     : chr "64C04F"
        ..$ title_page_background_color: chr "E8404C"
        ..$ title_page_color           : chr "FFFFFF"
        ..$ one_page_background_color  : chr "293380"
        ..$ text_color                 : chr "FFFFFF"
        ..$ text_color_blue            : chr "293380"
        ..$ box_color                  : chr "00185A"
        ..$ last_page_background_color : chr "293380"
        ..$ last_page_text_color       : chr "97B4DF"
        ..$ last_page_link_color       : chr "DBEACB"
       $ palette_contrast2:List of 10
        ..$ banner                     : chr "E8404C"
        ..$ title_page_background_color: chr "7B4FB7"
        ..$ title_page_color           : chr "FFFFFF"
        ..$ one_page_background_color  : chr "293380"
        ..$ text_color                 : chr "FFFFFF"
        ..$ text_color_blue            : chr "293380"
        ..$ box_color                  : chr "FDE828"
        ..$ last_page_background_color : chr "293380"
        ..$ last_page_text_color       : chr "97B4DF"
        ..$ last_page_link_color       : chr "DBEACB"
       $ palette_contrast3:List of 10
        ..$ banner                     : chr "004D76"
        ..$ title_page_background_color: chr "23C3F1"
        ..$ title_page_color           : chr "FFFFFF"
        ..$ one_page_background_color  : chr "293380"
        ..$ text_color                 : chr "FFFFFF"
        ..$ text_color_blue            : chr "293380"
        ..$ box_color                  : chr "E93C85"
        ..$ last_page_background_color : chr "293380"
        ..$ last_page_text_color       : chr "97B4DF"
        ..$ last_page_link_color       : chr "DBEACB"

---

    Code
      cd_color_palette("none")
    Condition
      Error in `cd_color_palette()`:
      ! color palette not defined

# cd_format_date() writes an English date

    Code
      suppressWarnings(cd_format_date(as.Date("2026-01-01"), lang = "en-US"))
    Output
      [1] "January  1, 2026"
    Code
      suppressWarnings(cd_format_date(as.Date("2026-12-31"), lang = "en-US"))
    Output
      [1] "December 31, 2026"

# cd_format_date() writes a German date by default and for German

    Code
      cd_format_date(as.Date("2026-03-01"))
    Output
      [1] "1. März 2026"
    Code
      cd_format_date(as.Date("2026-03-01"), lang = "de_CH")
    Output
      [1] "1. März 2026"
    Code
      cd_format_date(as.Date("2026-03-01"), lang = "de-CH")
    Output
      [1] "1. März 2026"
    Code
      cd_format_date(as.Date("2026-03-01"), lang = "de_DE")
    Output
      [1] "1. März 2026"
    Code
      cd_format_date(as.Date("2026-03-01"), lang = "de-DE")
    Output
      [1] "1. März 2026"
    Code
      cd_format_date(as.Date("2026-03-01"), lang = "german")
    Output
      [1] "1. März 2026"
    Code
      cd_format_date(as.Date(c("2026-01-01", "2026-12-31")), lang = "de-CH")
    Output
      [1] "1. Januar 2026"    "31. Dezember 2026"

# cd_knit_chunk_opts() sets the chunk options

    Code
      cd_knit_chunk_opts(metadata = list())
      str(knitr::opts_chunk$get(chunk_opts))
    Output
      List of 7
       $ fig.width : num 7.25
       $ fig.height: num 3.5
       $ fig.pos   : chr "h"
       $ cache     : logi FALSE
       $ message   : logi FALSE
       $ echo      : logi FALSE
       $ tidy      : logi FALSE
    Code
      getOption("knitr.table.format")
    Output
      [1] "latex"
    Code
      cd_knit_chunk_opts(metadata = list(wide = TRUE))
      str(knitr::opts_chunk$get(chunk_opts))
    Output
      List of 7
       $ fig.width : num 8.5
       $ fig.height: num 3.38
       $ fig.pos   : chr "h"
       $ cache     : logi FALSE
       $ message   : logi FALSE
       $ echo      : logi FALSE
       $ tidy      : logi FALSE
    Code
      cd_knit_chunk_opts(metadata = list(twocolumn = TRUE))
      str(knitr::opts_chunk$get(chunk_opts))
    Output
      List of 7
       $ fig.width : num 4
       $ fig.height: num 3.5
       $ fig.pos   : chr "h"
       $ cache     : logi FALSE
       $ message   : logi FALSE
       $ echo      : logi FALSE
       $ tidy      : logi FALSE
    Code
      cd_knit_chunk_opts(metadata = list(twocolumn = TRUE), fig.width = 5)
      str(knitr::opts_chunk$get(chunk_opts))
    Output
      List of 7
       $ fig.width : num 5
       $ fig.height: num 3.5
       $ fig.pos   : chr "h"
       $ cache     : logi FALSE
       $ message   : logi FALSE
       $ echo      : logi FALSE
       $ tidy      : logi FALSE
    Code
      cd_knit_chunk_opts(metadata = list(wide = TRUE), fig.height = 4, fig.pos = "t",
      cache = TRUE, message = TRUE, echo = TRUE, tidy = TRUE)
      str(knitr::opts_chunk$get(chunk_opts))
    Output
      List of 7
       $ fig.width : num 8.5
       $ fig.height: num 4
       $ fig.pos   : chr "t"
       $ cache     : logi TRUE
       $ message   : logi TRUE
       $ echo      : logi TRUE
       $ tidy      : logi TRUE

