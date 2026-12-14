# Alignment with the published study

The code deposit is aligned to the post-curation statistical analyses in Nguyen et al. (2023), DOI: 10.1111/gbi.12530.

| Paper component | Deposit R script | Output |
| --- | --- | --- |
| Four alpha-diversity indices for sieved and unsieved fractions | `03_alpha_diversity.R` | Alpha-diversity table and figure |
| Species accumulation using 1,000 random permutations | `04_species_accumulation.R` | Figure S2-style PDF and R objects |
| Bray–Curtis nMDS | `05_nmds.R` | Figure 8a-style ordination and scores |
| PERMANOVA for method, site, depth and interactions (999 permutations) | `06_permanova_envfit.R` | Table S6-style CSV |
| envfit for depth, salinity, temperature, and turbidity (999 permutations) | `06_permanova_envfit.R` | Table S7-style CSV |
| Separate sPLS models for sieved and unsieved ASV tables | `07_spls.R` | Model objects and correlation-image maps |

The published workflow used DADA2 for quality filtering, dereplication, ASV inference, read merging, and chimera removal, followed by LULU curation. The original repository does not contain the FASTQ manifest, trimming/quality profiles, DADA2 parameter values, LULU match list, or final curation thresholds required to reproduce that stage faithfully. Those preprocessing scripts should be added only with the original run inputs and parameters; this deposit does not substitute invented values.

The paper reports 1,384 retained ASVs after curation (1,354 sieved and 1,053 unsieved) and 5,483,500 retained reads. Check these totals against the input tables obtained from the published study before running the code.
