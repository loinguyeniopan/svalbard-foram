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

The `analysis-plotting/` directory contains the original analysis and plotting scripts. Scripts that correspond directly to main-paper figures use the figure number:

- `01_station_map.R` — Figure 1, sampling-station map.
- `03_rarefaction_curves.R` — Figure 3, rarefaction curves.
- `04_taxonomic_class_composition.R` — Figure 4, taxonomic class composition.
- `07_alpha_diversity.R` — Figure 7, alpha-diversity comparison.
- `08_nmds_ordination.R` — Figure 8, NMDS ordination.
- `09_spls_environment_associations.R` — Figure 9, sPLS environmental associations.

The `00_` scripts are supporting analyses, and each begins with a short note describing its purpose, paper link, and input files:

- `00_css_normalization.R` — prepares the CSS-normalized ASV table used for NMDS.
- `00_environmental_association_tests.R` — environmental association tests supporting Figure 8 and Tables S6-S7.
- `00_species_accumulation_support.R` — species-accumulation analysis supporting Figure S2.
- `00_bootstrap_clustering.R` — bootstrap hierarchical clustering supporting Figure 8 interpretation.
- `00_taxonomic_order_comparison.R` — order-level taxonomic comparison.
- `00_canonical_correspondence_analysis.R`, `00_canonical_correlation_analysis.R`, `00_chord_diagram_support.R`, and `00_phylogenetic_tree_support.R` — retained exploratory or supporting visualizations not presented as main-paper figures.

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

## License

This repository is licensed under the [GNU Affero General Public License v3.0](LICENSE).
