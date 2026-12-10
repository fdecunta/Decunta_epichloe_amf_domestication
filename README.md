[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25065623.svg)](https://doi.org/10.5281/zenodo.25065623)

# *Epichloë*–AMF interactions in wild vs. domesticated grasses

Decunta, F.A, Giachetti, V.I, Pérez L.I, Gundel P.

## Overview

This repository contains the data, phylogeny-building script, and R Markdown notebooks used in the meta-analysis (k = 58 effect sizes across 30 studies and 11 host grass species). Pre-rendered HTML reports (including full `sessionInfo()`), figures, and the time-calibrated Poaceae phylogeny are committed for direct inspection, and a `Makefile` is provided to reproduce all analyses and figures.

## Directory Structure

```
├── data/
│   ├── data_Decunta2026.csv        # Curated meta-analysis dataset
│   ├── phylo_VPhyloMaker2.tre      # Time-calibrated Poaceae phylogeny (pre-built)
│   └── raw/                        # Raw Scopus/WoS search exports and deduplicated titles
├── scripts/
│   └── build_phylo.R               # Builds data/phylo_VPhyloMaker2.tre via V.PhyloMaker2
├── notebooks/
│   ├── 00_data_overview.Rmd        # Dataset overview (papers/year, experiment types)
│   ├── 01_AMF.Rmd                  # Overall multilevel phylogenetic meta-analysis
│   ├── 02_AMF_wild_vs_dom.Rmd      # Wild vs. domesticated models, PGLS & sensitivity checks
│   ├── 03_Figure_1.Rmd             # Main Figure 1 & Figure S2
│   └── 04_Figure_2.Rmd             # Main Figure 2, Table S1 & Figure S3
├── RDS/                            # Fitted model & Stage-1 species objects reused across notebooks
├── figures/                        # Output main and supporting figures (PNG/PDF)
├── html/                           # Rendered HTML reports from notebooks
├── Makefile                        # Build automation (notebooks + optional phylo target)
└── LICENSE                         # MIT License
```

## Workflow & Outputs

Notebooks run sequentially (later plotting notebooks read model objects saved to `RDS/`):

| File | Analysis / Purpose | Saved Outputs |
| --- | --- | --- |
| `scripts/build_phylo.R` | Builds ultrametric Poaceae phylogeny (`V.PhyloMaker2`, `GBOTB.extended.WP`, Scenario S3) | `data/phylo_VPhyloMaker2.tre` |
| `notebooks/00_data_overview.Rmd` | Cumulative publications by domestication status and experiment-type summary | `html/00_data_overview.html` |
| `notebooks/01_AMF.Rmd` | Overall multilevel phylogenetic `lnRR` model (`dfs = "contain"`), publication bias, and sensitivity (ρ = 0.8, study & species LOO) | `RDS/res_overall.RDS`, `Figure_S4_funnel`, `Figure_S5_smallstudy`, `Figure_S6_timelag`, `Figure_S8_overall_LOO_study`, `Figure_S9_overall_LOO_species` |
| `notebooks/02_AMF_wild_vs_dom.Rmd` | Wild vs. domesticated moderator model, phylogeny vs. domestication ML LRTs & REML comparison, two-stage species-level PGLS (N = 11), moderated bias checks, LOO contrasts, and proportions-only (k = 54) arcsine-sqrt vs. raw `lnRR` sensitivity | `RDS/res2.RDS`, `RDS/res_nested_diff.RDS`, `RDS/sp_stage1.RDS`, `Figure_3_LOO_species`, `Figure_S7_LOO_study` |
| `notebooks/03_Figure_1.Rmd` | Main orchard plot (overall and wild vs. domesticated) and global study map | `Figure_1`, `Figure_S2_map` |
| `notebooks/04_Figure_2.Rmd` | Time-calibrated phylogeny + Stage-1 species forest plot (prints Table S1) and study-level effect-size clustering plot | `Figure_2`, `Figure_S3_study_clustering` |

## Requirements

Analyses were run with R (4.5.3; see `sessionInfo()` at the bottom of `html/01_AMF.html`–`html/04_Figure_2.html`), `make`, Pandoc (for `rmarkdown`), and Cairo PDF support (`cairo_pdf`).

- **CRAN packages** (required for all notebooks): `rmarkdown`, `ape`, `metafor`, `minter`, `orchaRd`, `ggplot2`, `patchwork`, `maps`
- **GitHub package** (optional, only to rebuild `data/phylo_VPhyloMaker2.tre`): `V.PhyloMaker2` (`remotes::install_github("jinyizju/V.PhyloMaker2")`)

## Running the Analysis

Clean previous outputs (`html/`, `figures/`, `RDS/`) and re-render all notebooks sequentially using the pre-built phylogeny in `data/phylo_VPhyloMaker2.tre` (runs completely offline):

```bash
make clean all
```

*(Optional)* Regenerate `data/phylo_VPhyloMaker2.tre` from `data/data_Decunta2026.csv` before running `make` (not executed by `make all` or removed by `make clean`):

```bash
make phylo
```
