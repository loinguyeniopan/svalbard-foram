source("r-script/00_functions.R")
load_packages(c("vegan", "ggplot2", "ggrepel"))
make_dirs()

counts <- read_counts("data/processed/asv_counts_combined.csv")
metadata <- read_metadata("data/processed/sample_metadata_validated.csv", rownames(counts))
bray <- vegan::vegdist(counts, method = "bray")
set.seed(123)
nmds <- vegan::metaMDS(bray, k = 2, trymax = 100, autotransform = FALSE, trace = 0)
site_scores <- cbind(as.data.frame(vegan::scores(nmds, display = "sites")), metadata)
site_scores$sample_id <- rownames(site_scores)
write.csv(site_scores, "results/tables/nmds_site_scores.csv", row.names = FALSE)
saveRDS(nmds, "results/tables/nmds_model.rds")

p <- ggplot(site_scores, aes(NMDS1, NMDS2, colour = site, shape = method, label = sample_id)) +
  geom_point(size = 3) + ggrepel::geom_text_repel(show.legend = FALSE) +
  theme_classic() + labs(colour = "Site", shape = "Fraction")
save_figure(p, "figure_8a_nmds.png")
