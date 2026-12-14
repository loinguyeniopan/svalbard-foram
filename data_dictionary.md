# Data dictionary

## `data/raw/asv_counts_sieved.csv` and `data/raw/asv_counts_unsieved.csv`

- First column: unique fraction-specific sample identifier (for example, `sieved_IS1` and `unsieved_IS1`).
- Remaining columns: ASV identifiers.
- Values: untransformed, non-negative integer read counts.
- Orientation: samples × ASVs.

## `data/raw/sample_metadata.csv`

- First column: unique fraction-specific sample identifier matching one of the ASV tables.
- `method`: exactly `sieved` or `unsieved`.
- `site`: Isfjorden, Wijdefjorden, Rijpfjorden, Nordaustlandet, or Edgeoya.
- `depth`: sampling depth.
- `bottom_salinity`, `surface_temperature`, `surface_salinity`, `bottom_temperature`, `bottom_turbidity`, and `surface_turbidity`: numeric environmental measurements.

Keep a copy of the exact raw data supplied to the analysis; scripts only create files under `data/processed/` and `results/`.
