% Adapted from fairmeta.cls v1.1 by dlp@meta.com, distributed with
% Context Language Models, arXiv:2609.37725v1 (CC BY 4.0).
% Reusable UT Austin preprint template. See NOTICE.txt for provenance.
% A project outside this folder sets \preprinttemplatedir before loading the class.
\NeedsTeXFormat{LaTeX2e}
\edef\preprint@classname{\@currpath\@currname}
\expandafter\ProvidesClass\expandafter{\preprint@classname}[2026/12/05 v1.0.1 UT Austin arXiv preprint]
\RequirePackage{iftex}
\RequirePDFTeX
% Encode word spaces for PDF copy/paste without changing the typeset layout.
\AtBeginDocument{%
  \pdfglyphtounicode{space}{0020}%
  \pdfinterwordspaceon
}
\providecommand{\preprinttemplatedir}{.}
\PassOptionsToPackage{table}{xcolor}
\LoadClassWithOptions{article}
\RequirePackage[top=2.25cm,bottom=2.5cm,left=2.5cm,right=2.5cm,columnsep=0.65cm]{geometry}
\RequirePackage{microtype,placeins,hyphenat,setspace,parskip}
\RequirePackage[english]{babel}
\RequirePackage{etoolbox}
\DisableLigatures[f]{family=sf*}
\RequirePackage[T1]{fontenc}
\RequirePackage{amsmath,amsfonts,amsthm}
\RequirePackage{newpxtext,newpxmath}
\renewcommand*\ttdefault{cmvtt}
\DeclareFontFamily{T1}{optimistic}{}
\edef\preprint@declarefonts{%
  \noexpand\DeclareFontShape{T1}{optimistic}{m}{n}{<->s*[0.88]\preprinttemplatedir/fonts/optimistic}{}%
  \noexpand\DeclareFontShape{T1}{optimistic}{b}{n}{<->s*[0.88]\preprinttemplatedir/fonts/optimistic}{}%
  \noexpand\DeclareFontShape{T1}{optimistic}{bx}{n}{<->s*[0.88]\preprinttemplatedir/fonts/optimistic}{}%
}
\preprint@declarefonts
\pdfmapline{+optimistic <\preprinttemplatedir/fonts/Optimistic.ttf <T1-WGL4.enc}
\renewcommand{\sfdefault}{optimistic}
\RequirePackage{graphicx,subcaption,booktabs,multirow,bm}
\RequirePackage[most]{tcolorbox}
\RequirePackage{xcolor}
\definecolor{arxivaccent}{HTML}{A55F32}
\definecolor{arxivheading}{HTML}{9D5C34}
\definecolor{arxivlinkcolor}{HTML}{A17B61}
\definecolor{arxivink}{HTML}{302B27}
\definecolor{arxivpanel}{HTML}{F7F2EB}
\definecolor{arxivmuted}{HTML}{76695F}
\RequirePackage[round,authoryear]{natbib}
\setcitestyle{citesep={;},aysep={,},yysep={,}}
\def\bibfont{\small}
\setlength{\bibsep}{3pt plus 1pt minus 1pt}
\RequirePackage{hyperref}
\hypersetup{colorlinks=true,linkcolor=arxivlinkcolor,citecolor=arxivlinkcolor,
  urlcolor=arxivlinkcolor,filecolor=arxivlinkcolor,pdfborder={0 0 0}}
\RequirePackage{titlesec}
\RequirePackage{needspace}
\titleformat*{\paragraph}{\bfseries\sffamily}
\titleformat*{\section}{\Large\sffamily\bfseries\color{arxivheading}}
\titleformat*{\subsection}{\large\sffamily\bfseries\color{arxivheading}}
\titleformat*{\subsubsection}{\normalsize\sffamily\bfseries\color{arxivheading}}
\DeclareTextFontCommand{\textbf}{\bfseries\sffamily}
\RequirePackage{caption}
\DeclareCaptionLabelSeparator{preprintspace}{}
\DeclareCaptionFormat{preprint}{{\sffamily\textbf{#1 #2}} #3}
\captionsetup{singlelinecheck=false,format=preprint,labelsep=preprintspace,font=small}
\captionsetup[sub]{singlelinecheck=true,format=preprint,labelsep=preprintspace,font=small}
\pagestyle{plain}
\raggedbottom
\setlength{\emergencystretch}{2em}
\renewcommand{\topfraction}{0.95}
\renewcommand{\bottomfraction}{0.9}
\renewcommand{\textfraction}{0.05}
\renewcommand{\floatpagefraction}{0.85}
\setcounter{topnumber}{4}
\setcounter{bottomnumber}{3}
\setcounter{totalnumber}{5}

% Public configuration. Empty URLs render labels without broken hyperlinks.
\RequirePackage{fontawesome5}
\newcommand{\preprintcolors}[3]{%
  \definecolor{arxivaccent}{HTML}{#1}%
  \definecolor{arxivpanel}{HTML}{#2}%
  \definecolor{arxivlinkcolor}{HTML}{#3}%
}
\newcommand{\preprintheadingcolor}[1]{\definecolor{arxivheading}{HTML}{#1}}
\newcommand{\preprint@abstract}{}
\newcommand{\preprintabstract}[1]{\def\preprint@abstract{#1}}
\newcommand{\preprint@logofile}{}
\newcommand{\preprint@logoheight}{0.75cm}
\newcommand{\preprintlogo}[2][0.75cm]{%
  \def\preprint@logoheight{#1}\def\preprint@logofile{#2}%
}
\newif\ifpreprint@project
\newif\ifpreprint@code
\newif\ifpreprint@links
\newcommand{\preprintproject}[2][\faGlobe]{%
  \preprint@projecttrue\preprint@linkstrue
  \def\preprint@projecticon{#1}\def\preprint@projecturl{#2}%
}
\newcommand{\preprintcode}[1]{%
  \preprint@codetrue\preprint@linkstrue\def\preprint@codeurl{#1}%
}
\newcommand{\preprint@projectlabel}{%
  \preprint@projecticon\,%
  \textcolor{arxivlinkcolor}{\textbf{Project}}%
}
\newcommand{\preprint@codelabel}{%
  {\color{black}\faGithub}\,%
  \textcolor{arxivlinkcolor}{\textbf{Code}}%
}
\newcommand{\preprint@linkrow}{%
  \begingroup
  \hypersetup{hidelinks}%
  \ifpreprint@project
    \ifdefempty{\preprint@projecturl}{\preprint@projectlabel}{%
      \href{\preprint@projecturl}{\preprint@projectlabel}}%
  \fi
  \ifpreprint@code
    \ifpreprint@project
      \enspace\textcolor{arxivmuted}{\textperiodcentered}\enspace
    \fi
    \ifdefempty{\preprint@codeurl}{\preprint@codelabel}{%
      \href{\preprint@codeurl}{\preprint@codelabel}}%
  \fi
  \endgroup
}

% The title panel is generic; manuscript configuration supplies its content.
\renewcommand{\@maketitle}{%
  \begin{tcolorbox}[enhanced,frame hidden,colback=arxivpanel,
    arc=10pt,left=0.5cm,right=0.5cm,top=0.5cm,bottom=0.5cm,
    before skip=0pt,after skip=0.35cm,grow to left by=1.5pt,grow to right by=1.5pt]
    {\raggedright\fontsize{24}{28}\selectfont
     \sffamily\bfseries\color{arxivaccent}\nohyphens{\@title}\par}
    \vspace{0.25cm}
    {\centering\sffamily\normalsize
     \begin{tabular}{@{}c@{}}\@author\end{tabular}\par}
    \ifpreprint@links
      \vspace{0.18cm}
      {\centering\small\preprint@linkrow\par}
      \vspace{0.25cm}
    \else
      \vspace{0.35cm}
    \fi
    \begingroup
      \renewenvironment{abstract}{\color{arxivink}\ignorespaces}{\par}
      \let\preprint@originaltextbf\textbf
      \renewcommand{\textbf}[1]{\textcolor{arxivaccent}{\preprint@originaltextbf{##1}}}
      \color{arxivink}\preprint@abstract\par
    \endgroup
    \vspace{0.25cm}
    \noindent\begin{minipage}[c]{0.70\linewidth}
      \small\color{arxivmuted}\textbf{Date}\enspace\@date
    \end{minipage}\hfill%
    \begin{minipage}[c]{0.28\linewidth}
      \raggedleft
      \ifdefempty{\preprint@logofile}{}{%
        \raisebox{-0.5\height}{\includegraphics[height=\preprint@logoheight]{\preprint@logofile}}}%
    \end{minipage}\par
  \end{tcolorbox}%
}
\renewcommand{\maketitle}{%
  \hypersetup{pdftitle={\@title}}%
  \begingroup
    \setlength{\parindent}{0pt}%
    \setlength{\parskip}{0pt}%
    \@maketitle
  \endgroup
  \thispagestyle{plain}%
}
\endinput
