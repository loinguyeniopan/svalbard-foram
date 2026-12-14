source("r-script/00_functions.R")
load_packages(c("vegan", "ggplot2"))
make_dirs()

counts <- read_counts("data/processed/asv_counts_combined.csv")
metadata <- read_metadata("data/processed/sample_metadata_validated.csv", rownames(counts))
alpha <- cbind(data.frame(
  sample_id = rownames(counts),
  observed_asvs = vegan::specnumber(counts),
  chao1 = vegan::estimateR(counts)["S.chao1", ],
  shannon = vegan::diversity(counts, "shannon"),
  simpson = vegan::diversity(counts, "simpson"),
  row.names = rownames(counts)
), metadata)
write.csv(alpha, "results/tables/alpha_diversity.csv", row.names = FALSE)

if (all(c("site", "method") %in% names(alpha))) {
  p <- ggplot(alpha, aes(site, observed_asvs, fill = method)) +
    geom_boxplot(outlier.shape = NA) + geom_jitter(width = 0.12) +
    theme_classic() + labs(x = NULL, y = "Observed ASVs", fill = "Fraction")
  save_figure(p, "figure_alpha_observed_asvs.png")
}
