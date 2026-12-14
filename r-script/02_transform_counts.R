source("r-script/00_functions.R")
load_packages("vegan")
make_dirs()

for (method in c("sieved", "unsieved")) {
  counts <- read_counts(file.path("data/processed", paste0("asv_counts_", method, ".csv")))
  write.csv(relative_abundance(counts),
            file.path("data/processed", paste0("asv_relative_abundance_", method, ".csv")))
  write.csv(vegan::decostand(counts, method = "hellinger"),
            file.path("data/processed", paste0("asv_hellinger_", method, ".csv")))
}
