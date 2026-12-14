source("r-script/00_functions.R")
load_packages("vegan")
make_dirs()

counts <- read_counts("data/processed/asv_counts_combined.csv")
metadata <- read_metadata("data/processed/sample_metadata_validated.csv", rownames(counts))
required <- c("method", "site", "depth")
if (!all(required %in% names(metadata))) {
  stop("PERMANOVA requires metadata columns: ", paste(required, collapse = ", "), call. = FALSE)
}
bray <- vegan::vegdist(counts, method = "bray")

# Table S6: effects of fraction/method, site, depth, and their interactions; 999 permutations.
set.seed(123)
permanova <- vegan::adonis2(bray ~ method * site * depth, data = metadata, permutations = 999)
write.csv(as.data.frame(permanova), "results/tables/table_s6_permanova.csv")

# Table S7: environmental vectors fitted to the paper's NMDS configuration.
environmental_variables <- c(
  "depth", "bottom_salinity", "surface_temperature", "surface_salinity",
  "bottom_temperature", "bottom_turbidity", "surface_turbidity"
)
missing <- setdiff(environmental_variables, names(metadata))
if (length(missing)) stop("Missing environmental variables: ", paste(missing, collapse = ", "), call. = FALSE)
nmds <- readRDS("results/tables/nmds_model.rds")
fit <- vegan::envfit(nmds, metadata[, environmental_variables], permutations = 999, na.rm = TRUE)
vectors <- cbind(variable = rownames(vegan::scores(fit, display = "vectors")),
                 as.data.frame(vegan::scores(fit, display = "vectors")),
                 p_value = fit$vectors$pvals)
write.csv(vectors, "results/tables/table_s7_envfit.csv", row.names = FALSE)
