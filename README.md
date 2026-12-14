# Analysis code for the Svalbard study

This repository is a code deposit accompanying Nguyen et al. (2023), *Metabarcoding reveals high diversity of benthic foraminifera linked to water masses circulation at coastal Svalbard*, **Geobiology** 21, 133–150, https://doi.org/10.1111/gbi.12530. It is not an R package.

The code reproduces the post-curation analyses reported in the paper: alpha diversity, species accumulation, Bray–Curtis NMDS, PERMANOVA, envfit, and sPLS. The associated raw sequencing reads are available through SRA BioProject `PRJNA768352`; supporting data are provided with the original article.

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

## Repository layout

- `code/`: numbered R scripts, executed in order.

## Data and outputs

No data or generated results are stored in this repository. Obtain the original data from the published article and SRA BioProject `PRJNA768352`. Before running the scripts, create `data/raw/` locally and place the required input tables there. The scripts generate `data/processed/` and `results/` locally; these are intentionally excluded from the repository.

## Scope

The study used 15 stations from Isfjorden, Wijdefjorden, Rijpfjorden, Nordaustlandet, and Edgeøya, with sieved and unsieved sediment fractions. Older DADA2 installation notes, tutorial fragments, LULU examples, CCA, and experimental plotting scripts were intentionally excluded from the runnable deposit because the original repository did not provide the required raw-read manifests, trimming parameters, matching lists, or complete inputs.
