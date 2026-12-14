source("r-script/00_functions.R")
load_packages("vegan")
make_dirs()

# Figure S2: 1,000 random permutations for each fraction, as described in the paper.
for (method in c("sieved", "unsieved")) {
  counts <- read_counts(file.path("data/processed", paste0("asv_counts_", method, ".csv")))
  set.seed(123)
  curve <- vegan::specaccum(counts, method = "random", permutations = 1000)
  saveRDS(curve, file.path("results/tables", paste0("species_accumulation_", method, ".rds")))
}

pdf("results/figures/figure_s2_species_accumulation.pdf", width = 8, height = 6)
plot(readRDS("results/tables/species_accumulation_sieved.rds"), ci.type = "polygon",
     col = "#0072B2", ci.col = grDevices::adjustcolor("#0072B2", alpha.f = 0.2),
     xlab = "Number of samples", ylab = "Observed ASVs")
plot(readRDS("results/tables/species_accumulation_unsieved.rds"), add = TRUE, ci.type = "polygon",
     col = "#D55E00", ci.col = grDevices::adjustcolor("#D55E00", alpha.f = 0.2))
legend("bottomright", c("Sieved", "Unsieved"), col = c("#0072B2", "#D55E00"), lty = 1, bty = "n")
dev.off()
