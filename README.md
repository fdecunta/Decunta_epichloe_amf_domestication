# Plant domestication shifts within-host symbiont interactions from facilitation to competition: evidence from _Epichloë_ endophytes and arbuscular mycorrhizal fungi

Decunta, F.A, Giachetti, V.I, Pérez L.I, Gundel P.

## Overview

This repository contains all the data and code with the meta-analysis. Rmarkdown notebooks contains code for the statistical analysis and the creation of the plots.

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

## Notebooks

The analysis is organized into the following sequential notebooks:

- **00_data_overview.Rmd** - Initial data exploration and summary statistics
- **01_AMF.Rmd** - Arbuscular mycorrhizal fungi analysis
- **02_AMF_wild_vs_dom.Rmd** - Comparative analysis between wild and domesticated AMF
- **03_Figure_1.Rmd** - Generation Figure 1
- **04_Figure_2.Rmd** - Generation Figure 2

## Running the Analysis

Build all notebooks and generate HTML reports:

```bash
make all
```

Clean all generated outputs:

```bash
make clean
```

## Output Files

- **HTML Reports**: Rendered analysis notebooks with code, outputs, and visualizations
- **Figures**: Publication-ready figures generated during analysis
- **RDS Files**: Processed data objects for efficient reuse across notebooks
