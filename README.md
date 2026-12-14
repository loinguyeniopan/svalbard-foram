# R scripts for the Svalbard foraminifera metabarcoding study

This repository contains the R scripts used for the post-curation community analyses in Nguyen et al. (2023), *Metabarcoding reveals high diversity of benthic foraminifera linked to water masses circulation at coastal Svalbard*, **Geobiology**, 21, 133–150. [https://doi.org/10.1111/gbi.12530](https://doi.org/10.1111/gbi.12530)

## About

The study used sedimentary-DNA metabarcoding to investigate benthic foraminiferal communities from 15 stations across five Svalbard localities: Isfjorden, Wijdefjorden, Rijpfjorden, Nordaustlandet, and Edgeøya. It compares sieved and unsieved sediment fractions and examines how community composition relates to sampling site, depth, and environmental conditions.

The scripts retain the original author workflow and cover the downstream analyses reported in the paper:

- input validation and count-table transformation;
- alpha diversity and species-accumulation analysis;
- Bray–Curtis non-metric multidimensional scaling (NMDS);
- PERMANOVA and environmental-vector fitting (`envfit`); and
- sparse partial least-squares regression (sPLS).

## Repository contents

The `r-script/` directory contains the original analysis and plotting scripts. They are organized by analysis task rather than as a single automated pipeline.

## Requirements

Package requirements vary by script and are declared at the top of each file. Core packages include `vegan`, `ggplot2`, `ggrepel`, `mixOmics`, `metagenomeSeq`, `phyloseq`, and `iNEXT`.

```r
install.packages(c("vegan", "ggplot2", "ggrepel"))
if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
BiocManager::install("mixOmics")
```

## Data availability

This repository contains analysis code only. Raw sequencing reads are available from NCBI SRA BioProject `PRJNA768352`; supporting data and study details are available with the original article.

## Scope

Raw-read processing and ASV curation were performed in the SLIM pipeline. This repository focuses on the final curated ASV tables and the downstream analyses presented in the paper.
