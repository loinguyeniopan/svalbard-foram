# Run from the repository root after placing data in data/raw/.
scripts <- c(
  "01_validate_input.R", "02_alpha_diversity.R", "03_species_accumulation.R",
  "04_nmds.R", "05_permanova_envfit.R", "06_spls.R"
)
for (script in scripts) source(file.path("r-script", script))
