# Decunta Epichloe AMF Domestication

Analysis and documentation of arbuscular mycorrhizal fungi (AMF) domestication in relation to *Epichloe* fungal endophytes.

## Overview

This repository contains research notebooks, data analysis scripts, and generated outputs examining the interaction and domestication patterns of AMF and *Epichloe* associations. The project uses R-based analysis with RMarkdown notebooks to document the scientific workflow and generate reproducible reports.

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
- **03_Figure_1.Rmd** - Generation of manuscript Figure 1
- **04_Figure_2.Rmd** - Generation of manuscript Figure 2

## Getting Started

### Requirements

- R and Rscript
- RMarkdown package
- Additional R dependencies (see individual notebook requirements)

### Running the Analysis

Build all notebooks and generate HTML reports:

```bash
make all
```

Clean all generated outputs:

```bash
make clean
```

Run individual notebooks:

```bash
make notebooks/00_data_overview.html
```

## Output Files

- **HTML Reports**: Rendered analysis notebooks with code, outputs, and visualizations
- **Figures**: Publication-ready figures generated during analysis
- **RDS Files**: Processed data objects for efficient reuse across notebooks

## License

*To be specified*

## Contact

For questions or more information, contact the repository owner: [@fdecunta](https://github.com/fdecunta)
