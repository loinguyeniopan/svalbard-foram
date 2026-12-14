# Common functions for the Svalbard community-analysis code deposit.

fractions <- c("sieved", "unsieved")
environmental_variables <- c(
  "depth", "bottom_salinity", "surface_temperature", "surface_salinity",
  "bottom_temperature", "bottom_turbidity", "surface_turbidity"
)

load_packages <- function(packages) {
  missing <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
  if (length(missing)) {
    stop("Missing R packages: ", paste(missing, collapse = ", "),
         ". See README.md for installation instructions.", call. = FALSE)
  }
  invisible(lapply(packages, library, character.only = TRUE))
}

read_counts <- function(path) {
  x <- as.matrix(read.csv(path, row.names = 1, check.names = FALSE))
  storage.mode(x) <- "numeric"
  if (anyNA(x) || any(x < 0) || any(x != round(x))) {
    stop("ASV counts must be non-missing, non-negative integers.", call. = FALSE)
  }
  if (any(rowSums(x) == 0)) stop("Remove samples with zero reads before analysis.", call. = FALSE)
  x
}

read_metadata <- function(path, sample_ids) {
  x <- read.csv(path, row.names = 1, check.names = FALSE)
  missing_ids <- setdiff(sample_ids, rownames(x))
  if (length(missing_ids)) {
    stop("Metadata missing sample IDs: ", paste(missing_ids, collapse = ", "), call. = FALSE)
  }
  x[sample_ids, , drop = FALSE]
}

relative_abundance <- function(x) sweep(x, 1, rowSums(x), "/")

make_dirs <- function() {
  dir.create("data/processed", recursive = TRUE, showWarnings = FALSE)
  dir.create("results/tables", recursive = TRUE, showWarnings = FALSE)
  dir.create("results/figures", recursive = TRUE, showWarnings = FALSE)
}

save_figure <- function(plot, name, width = 8, height = 6) {
  ggplot2::ggsave(file.path("results/figures", name), plot,
                  width = width, height = height, dpi = 300)
}
