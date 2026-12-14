# Code and data-analysis workflow for the Svalbard study

This repository is a code deposit accompanying Nguyen et al. (2023), *Metabarcoding reveals high diversity of benthic foraminifera linked to water masses circulation at coastal Svalbard*, **Geobiology** 21, 133–150, https://doi.org/10.1111/gbi.12530. It is not an R package.

The code reproduces the post-curation analyses reported in the paper: alpha diversity, species accumulation, Bray–Curtis NMDS, PERMANOVA, envfit, and sPLS. Raw sequencing reads are available in SRA BioProject `PRJNA768352`; the deposited code starts with the final, curated ASV tables.

## Reproducibility

Use R 4.3 or later. Install dependencies once before running the analysis:

```r
install.packages(c("vegan", "ggplot2", "ggrepel"))
if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
BiocManager::install("mixOmics")
```

Run all analyses from the repository root:

```r
source("code/run_all.R")
source("code/99_session_info.R")
```

## Directory layout

- `code/`: numbered R scripts, executed in order.
- `data/raw/`: deposited final ASV tables and station metadata.
- `data/processed/`: generated normalized tables; do not edit manually.
- `results/tables/` and `results/figures/`: generated paper outputs.

## Required inputs

See [data_dictionary.md](data_dictionary.md) and [methods_alignment.md](methods_alignment.md). The scripts deliberately use named variables, not fixed column positions.

## Scope

The study used 15 stations from Isfjorden, Wijdefjorden, Rijpfjorden, Nordaustlandet, and Edgeøya, with sieved and unsieved sediment fractions. Older DADA2 installation notes, tutorial fragments, LULU examples, CCA, and experimental plotting scripts were intentionally excluded from the runnable deposit because the original repository did not provide the required raw-read manifests, trimming parameters, matching lists, or complete inputs.
