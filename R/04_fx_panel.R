# ------------------------------------------------------------------------------
# Script: 04_fx_panel.R
# Purpose: Build an FX-only monthly panel for ADF/Granger tests, including THA.
#          Uses only fx_usd_eop and its first difference, so REER/reserve gaps
#          do not drop Thailand from the time-series analysis.
# Inputs:  data/processed/panel_wide_imf_raw.rds (output of 01_import_imf.R)
# Outputs: data/processed/fx_pw.rds
#          outputs/tables/fx_panel_check.csv
# Depends on: R/00_config.R, R/01_import_imf.R
# ------------------------------------------------------------------------------

source(here::here("R", "00_config.R"))

raw_path <- file.path(PATH_PROCESSED, "panel_wide_imf_raw.rds")
if (!file.exists(raw_path)) {
  stop("Missing ", raw_path, "; run R/01_import_imf.R first.", call. = FALSE)
}

FX_COUNTRIES <- c("THA", "IDN", "MYS", "PHL")
FX_END_DATE <- as.Date("2007-12-01")

panel_wide <- readRDS(raw_path)

# ---- Date handling and monthly completion (same convention as 03_clean.R) -----
panel_wide <- panel_wide |>
  dplyr::mutate(date = as.Date(paste0(
    substr(TIME_PERIOD, 1, 4), "-",
    substr(TIME_PERIOD, 7, 8), "-01"
  ))) |>
  dplyr::filter(date >= as.Date(START_DATE)) |>
  dplyr::group_by(COUNTRY) |>
  tidyr::complete(date = seq(min(date), max(date), by = "month")) |>
  dplyr::ungroup()

# ---- Keep only what the time-series tests need --------------------------------
fx_pw <- panel_wide |>
  dplyr::filter(COUNTRY %in% FX_COUNTRIES, date <= FX_END_DATE) |>
  dplyr::select(COUNTRY, date, fx_usd_eop) |>
  dplyr::arrange(COUNTRY, date)

# ---- Missingness before interpolation -----------------------------------------
missing_before <- fx_pw |>
  dplyr::group_by(COUNTRY) |>
  dplyr::summarise(
    n_months = dplyr::n(),
    missing_before = sum(is.na(fx_usd_eop)),
    .groups = "drop"
  )

# ---- Interpolate short gaps using the same rule as 03_clean.R -----------------
fx_pw <- fx_pw |>
  dplyr::group_by(COUNTRY) |>
  dplyr::mutate(
    fx_usd_eop = zoo::na.approx(fx_usd_eop, na.rm = FALSE, maxgap = 3)
  ) |>
  dplyr::ungroup()

missing_after <- fx_pw |>
  dplyr::group_by(COUNTRY) |>
  dplyr::summarise(
    missing_after = sum(is.na(fx_usd_eop)),
    .groups = "drop"
  )

fx_check <- dplyr::left_join(missing_before, missing_after, by = "COUNTRY") |>
  dplyr::mutate(filled = missing_before - missing_after) |>
  dplyr::select(COUNTRY, n_months, missing_before, filled, missing_after) |>
  dplyr::arrange(match(COUNTRY, FX_COUNTRIES))

print(as.data.frame(fx_check), row.names = FALSE)
readr::write_csv(fx_check, file.path(PATH_TABLES, "fx_panel_check.csv"))

# ---- First difference of log exchange rate ------------------------------------
fx_pw <- fx_pw |>
  dplyr::group_by(COUNTRY) |>
  dplyr::arrange(date, .by_group = TRUE) |>
  dplyr::mutate(dl_fx = log(fx_usd_eop) - dplyr::lag(log(fx_usd_eop))) |>
  dplyr::ungroup() |>
  dplyr::arrange(COUNTRY, date)

saveRDS(fx_pw, file.path(PATH_PROCESSED, "fx_pw.rds"))

message("04_fx_panel.R complete: fx_pw saved with ", nrow(fx_pw), " rows.")
