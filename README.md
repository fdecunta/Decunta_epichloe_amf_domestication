[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.19856694.svg)](https://doi.org/10.5281/zenodo.19856694)

# Plant domestication shifts within-host symbiont interactions from facilitation to competition: evidence from _Epichloë_ endophytes and arbuscular mycorrhizal fungi

Decunta, F.A, Giachetti, V.I, Pérez L.I, Gundel P.

## Overview

This repository contains all the data and code used in the meta-analysis. The code is in Rmarkdown notebooks and can be exported to html. 

A __Makefile__ is provided for reproducibility.

## Directory Structure

```
├── notebooks/          # RMarkdown source files for analysis
│   ├── 00_data_overview.Rmd
│   ├── 01_AMF.Rmd
│   ├── 02_AMF_wild_vs_dom.Rmd
│   ├── 03_Figure_1.Rmd
│   └── 04_Figure_2.Rmd
├── html/               # Generated HTML reports from notebooks
├── figures/            # Output figures and visualizations
├── data/               # Input data files
├── RDS/                # R serialized data objects
└── Makefile            # Build automation
```

## Running the Analysis

Clean previous outputs, build all notebooks and generate HTML reports:

```bash
make clean all
```
