# Personal Quarto CV conforming to ASU FSE format

I use the following resources/steps to prepare my CV:

1. Use Quarto markdown to prepare the CV
1. Use a customized quarto extension based on a `LaTex` template, originally developed by [Prof. Robert Hyndman](https://github.com/robjhyndman/CV). New macros for `biblatex` package were created to annotate authors using the symbols required by ASU FSE. 
1. Use Zotero to manage my publications. I use the `Better BibLatex` plugin and use the `Extra` field to define the author annotations, `tex.author+an: 1=phd; 2=corresponding`. This will create a line of `author+an = {1=phd; 2=corresponding}` in the `bib` entry. With the macros defined in the `LaTex` template, symbols corresponding to each annotation type will be added to the authors' names. I also turn on the `automatic export` function so that whenever there is a change to my publication collection, the `bib` file is automatically updated. 
1. Use `csv` files as the source for various lists
1. Use `R` to prepare tables and to calculate various statistics such as paper numbers, grant amount, etc. 
1. Use `renv.lock` to reproduce the R environment, including `RefManageR` 1.3.0 and `bibtex` 0.4.2.3 for the BibLaTeX author annotations.

## Render the full CV on Linux

Use Quarto, R 4.1.2 and a TeX installation with Biber. The render needs Internet access to fetch live citation statistics from Google Scholar. If TeX is missing, run `quarto install tinytex`. From the project directory on either machine, run

```sh
sh render-cv.sh
```

The script restores the packages in `renv.lock`, executes the CV against the current data, and writes `JulianTaoCV.pdf`. Each machine keeps its package library under `~/.local/share/R/jtaocv/library` by default, outside Dropbox. The script uses the private R installation under `~/.local/share/R/jtaocv/runtime/4.1.2` when present, and otherwise uses R from the shell. Set `QUARTO_R` to select another R installation explicitly.

Thanks go to Prof. Robert Hyndman for the beautiful and professional CV template as well as the handy helper R functions. 
I also referred to the blog post by Prof. Kasper Hansen on [Formatting your bibliography in LaTex](http://www.hansenlab.org/cv_bibliography_tex)

