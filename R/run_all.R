# ------------------------------------------------------------------------------
# Script: run_all.R
# Purpose: Run the full AFC empirical pipeline in order from a fresh R
#          session.
# Inputs:  .Renviron with FRED_API_KEY; network access for IMF/FRED APIs.
# Outputs: All artifacts written by scripts 01, 04_fx_panel, 05 and 07 into data/ and outputs/.
# Depends on: R/00_config.R, R/01_import_imf.R, R/04_fx_panel.R,
#             R/05_analysis_timeseries.R, R/07_visualisation.R
# ------------------------------------------------------------------------------

# Run from project root. This script uses here::here() via sourced scripts.
source(here::here("R", "00_config.R"))
source(here::here("R", "01_import_imf.R"))
# Granger/ADF use only exchange-rate depreciation, so use the FX-only panel
# built from 01 by 04_fx_panel.R; 02-04 remain for the wider REER/rdf pipeline.
source(here::here("R", "04_fx_panel.R"))
source(here::here("R", "05_analysis_timeseries.R"))
source(here::here("R", "07_visualisation.R"))

message("run_all.R complete: pipeline finished.")
