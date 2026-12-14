source("r-script/00_functions.R")
make_dirs()

# The paper analysed sieved and unsieved sediment fractions separately.
sieved <- read_counts("data/raw/asv_counts_sieved.csv")
unsieved <- read_counts("data/raw/asv_counts_unsieved.csv")
metadata <- read_metadata("data/raw/sample_metadata.csv", c(rownames(sieved), rownames(unsieved)))

if (!"method" %in% names(metadata)) stop("Metadata must contain a 'method' column.", call. = FALSE)
if (!all(metadata[rownames(sieved), "method"] == "sieved") ||
    !all(metadata[rownames(unsieved), "method"] == "unsieved")) {
  stop("The metadata 'method' values must be 'sieved' and 'unsieved' and match the two count tables.", call. = FALSE)
}

# Retain the union of ASVs; absent ASVs have zero reads in that fraction.
asvs <- union(colnames(sieved), colnames(unsieved))
pad_asvs <- function(x) {
  out <- matrix(0, nrow(x), length(asvs), dimnames = list(rownames(x), asvs))
  out[, colnames(x)] <- x
  out
}
counts <- rbind(pad_asvs(sieved), pad_asvs(unsieved))

write.csv(sieved, "data/processed/asv_counts_sieved.csv")
write.csv(unsieved, "data/processed/asv_counts_unsieved.csv")
write.csv(counts, "data/processed/asv_counts_combined.csv")
write.csv(metadata, "data/processed/sample_metadata_validated.csv")
message("Validated ", nrow(sieved), " sieved and ", nrow(unsieved), " unsieved samples.")
