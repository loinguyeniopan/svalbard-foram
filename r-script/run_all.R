# Run from the repository root after placing data in data/raw/.
for (script in sprintf("%02d_%s.R", 1:7, c(
  "validate_input", "transform_counts", "alpha_diversity", "species_accumulation",
  "nmds", "permanova_envfit", "spls"
))) source(file.path("r-script", script))
