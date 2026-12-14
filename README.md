# R scripts for the Svalbard foraminifera metabarcoding study

This repository contains the R scripts used for the post-curation community analyses in Nguyen et al. (2023), *Metabarcoding reveals high diversity of benthic foraminifera linked to water masses circulation at coastal Svalbard*, **Geobiology**, 21, 133–150. [https://doi.org/10.1111/gbi.12530](https://doi.org/10.1111/gbi.12530)

## About

The study used sedimentary-DNA metabarcoding to investigate benthic foraminiferal communities from 15 stations across five Svalbard localities: Isfjorden, Wijdefjorden, Rijpfjorden, Nordaustlandet, and Edgeøya. It compares sieved and unsieved sediment fractions and examines how community composition relates to sampling site, depth, and environmental conditions.

The scripts in this repository cover the downstream analyses reported in the paper:

- input validation and count-table transformation;
- alpha diversity and species-accumulation analysis;
- Bray–Curtis non-metric multidimensional scaling (NMDS);
- PERMANOVA and environmental-vector fitting (`envfit`); and
- sparse partial least-squares regression (sPLS).

## Repository contents

The `r-script/` directory contains numbered R scripts intended to be run in sequence. Shared helper functions are stored in `00_functions.R`.

## Requirements

The scripts were prepared for R 4.3 or later and require `vegan`, `ggplot2`, `ggrepel`, and `mixOmics`.

```r
install.packages(c("vegan", "ggplot2", "ggrepel"))
if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
BiocManager::install("mixOmics")
```

## Data availability

This repository contains analysis code only. Raw sequencing reads are available from NCBI SRA BioProject `PRJNA768352`; supporting data and study details are available with the original article.

## Scope

The raw-read processing stage used DADA2 followed by LULU curation. Those steps are not included here because the original repository does not provide the corresponding FASTQ manifest, trimming parameters, quality profiles, or LULU match list. This repository therefore focuses on the final curated ASV tables and the downstream analyses presented in the paper.
