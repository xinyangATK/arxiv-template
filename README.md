# UT Austin arXiv Template

A lightweight LaTeX preprint template for **UT Austin research papers**. Warm orange headings, muted citation links, centered authors, and a title panel with optional project links and the UT Austin logo.

This is an independent template, not an official university or arXiv publication format.

[View the example PDF](preview/example.pdf)

![Preview of the generic example paper](preview/example.png)

## Quick start

**Overleaf**: download this repository as a ZIP, upload it as a new project, and select `main.tex` as the main document with **pdfLaTeX** as the compiler.

**Locally**: use a full TeX Live or MacTeX installation with `latexmk`.

```sh
git clone https://github.com/xinyangATK/arxiv-template.git
cd arxiv-template
make
```

The PDF is written to `build/main.pdf`. Run `make clean` to remove generated build files.

The template includes explicit word-space characters in the PDF for more reliable copying and pasting.

## Make it yours

Edit `main.tex` to replace the example title, authors, abstract, and sections. Add references to `references.bib`.

```latex
\title{Your Paper Title}
\author{%
  \bfseries First Author \quad Second Author \\
  \normalfont\small The University of Texas at Austin
}
\date{\today}
\hypersetup{pdfauthor={First Author, Second Author}}

\preprintabstract{Your abstract goes here.}
\preprintproject{https://example.com/project}
\preprintcode{https://example.com/code}
\preprintlogo[0.75cm]{assets/utexas-logo.pdf}
```

An empty URL, such as `\preprintproject{}`, displays the label without a hyperlink. Remove the command to hide the item. Remove `\preprintlogo` to omit the institutional mark.

For multiple affiliations, replace the author block with, for example,

```latex
\author{%
  \bfseries First Author$^{1}$ \quad Second Author$^{2}$ \\
  \normalfont\small $^{1}$The University of Texas at Austin \\
  \normalfont\small $^{2}$Partner Institution
}
```

Optional color overrides use hex values without `#`.

```latex
\preprintcolors{A55F32}{F7F2EB}{A17B61} % Title, panel, links/citations
\preprintheadingcolor{9D5C34}         % Section headings
```

## Files

- `main.tex` and `references.bib` contain a generic example with no real experimental results.
- `utpreprint.cls` defines the layout and configuration commands.
- `fonts/` and `plainnat.bst` provide the bundled heading font and bibliography style.
- `assets/` contains the UT Austin logo in PDF and SVG formats.
- `preview/` contains the compiled example and its image preview.

Keep the class, fonts, bibliography style, and any used assets with your source files when moving the project. The template uses **pdfLaTeX + BibTeX**.

## Credits

Adapted from `fairmeta.cls`, distributed with [Context Language Models](https://arxiv.org/abs/2609.37725), with a warm orange palette and reusable title, link, and logo interfaces. See [NOTICE.txt](NOTICE.txt) for source and asset attribution. The UT Austin mark remains the property of the university.
