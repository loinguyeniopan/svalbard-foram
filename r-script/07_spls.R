source("r-script/00_functions.R")
load_packages("mixOmics")
make_dirs()

metadata <- read.csv("data/processed/sample_metadata_validated.csv", row.names = 1, check.names = FALSE)
environmental_variables <- c(
  "depth", "bottom_salinity", "surface_temperature", "surface_salinity",
  "bottom_temperature", "bottom_turbidity", "surface_turbidity"
)

# Table S8: fit each fraction separately against the seven reported environmental variables.
for (method in c("sieved", "unsieved")) {
  counts <- read_counts(file.path("data/processed", paste0("asv_counts_", method, ".csv")))
  env <- metadata[rownames(counts), environmental_variables, drop = FALSE]
  if (anyNA(env)) stop("Environmental data contain missing values for ", method, ".", call. = FALSE)
  ncomp <- min(2L, nrow(counts) - 1L, ncol(env))
  model <- mixOmics::spls(log1p(relative_abundance(counts)), scale(env),
                          ncomp = ncomp, mode = "regression")
  saveRDS(model, file.path("results/tables", paste0("spls_", method, ".rds")))
  pdf(file.path("results/figures", paste0("spls_cim_", method, ".pdf")), width = 10, height = 8)
  mixOmics::cim(model, comp = seq_len(ncomp), row.names = FALSE,
                xlab = "Environmental variables", ylab = "ASVs")
  dev.off()
}
