# Shared settings and helper functions.
# Find the project root from the script location, not just the current R working directory.
.find_project_root <- function() {
  candidates <- c(getwd())
  ofiles <- vapply(sys.frames(), function(x) {
    if (is.null(x$ofile)) "" else as.character(x$ofile)[1]
  }, character(1))
  ofiles <- ofiles[nzchar(ofiles)]
  if (length(ofiles)) candidates <- c(candidates, dirname(normalizePath(tail(ofiles, 1), mustWork = FALSE)))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    active <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(active)) candidates <- c(candidates, dirname(normalizePath(active, mustWork = FALSE)))
  }
  expanded <- unique(c(candidates, dirname(candidates)))
  for (p in expanded) {
    if (file.exists(file.path(p, "code", "config.R")) && file.exists(file.path(p, "data"))) {
      return(normalizePath(p, mustWork = TRUE))
    }
  }
  stop("Cannot locate the project root. Open the extracted 'se375-doe-project' folder in RStudio, then run code/00_run_all.R.")
}
setwd(.find_project_root())
rm(.find_project_root)

if (!requireNamespace("ggplot2", quietly = TRUE)) {
  stop("Install ggplot2 first: install.packages('ggplot2')")
}
library(ggplot2)

TARGET_IN <- 70
ALPHA <- 0.05

# Leave FALSE unless the paper data log confirms the four trial corrections.
APPLY_TRIAL_CORRECTION <- FALSE
CORRECTION_TRIALS <- c(4, 12, 20, 28)

dir.create("output/figures", recursive = TRUE, showWarnings = FALSE)
dir.create("output/tables", recursive = TRUE, showWarnings = FALSE)

add_labels <- function(d) {
  d$tension_f <- factor(d$tension_level, levels = c(0, 1),
                        labels = c("Low (pin 4)", "High (pin 1)"))
  d$stop_f <- factor(d$stop_level, levels = c(0, 1),
                     labels = c("Low (105 deg)", "High (90 deg)"))
  d$proj_f <- factor(d$projectile_level, levels = c(0, 1),
                     labels = c("Low (red)", "High (dimpled)"))
  d
}

load_clean <- function() {
  clean_file <- "data/statapult_experiment_clean.csv"
  
  # If the cleaning script has not been run yet, build the analysis data
  # directly from the supplied raw CSV. This prevents "load_clean not found"
  # and missing-clean-file errors when this script is run by itself.
  if (!file.exists(clean_file)) {
    raw_file <- "data/statapult_experiment_raw.csv"
    if (!file.exists(raw_file)) {
      stop("Cannot find data/statapult_experiment_raw.csv. Open the project root first.")
    }
    d <- read.csv(raw_file, stringsAsFactors = FALSE)
    required <- c("run_order", "trial_id", "tension_level", "stop_level",
                  "projectile_level", "distance_in")
    missing_cols <- setdiff(required, names(d))
    if (length(missing_cols)) {
      stop("Missing required data columns: ", paste(missing_cols, collapse = ", "))
    }
    if (anyNA(d[, required])) stop("Required data contain missing values.")
    if (APPLY_TRIAL_CORRECTION) {
      idx <- d$trial_id %in% CORRECTION_TRIALS
      if (sum(idx) != length(CORRECTION_TRIALS)) {
        stop("Not all correction trial IDs were found in the raw data.")
      }
      d$projectile_level[idx] <- 0
      d$projectile[idx] <- "red"
    }
    d$A <- ifelse(d$tension_level == 1, 1, -1)
    d$B <- ifelse(d$stop_level == 1, 1, -1)
    d$C <- ifelse(d$projectile_level == 1, 1, -1)
    d$cell <- paste0("T", d$tension_level, "_S", d$stop_level,
                     "_P", d$projectile_level)
    write.csv(d, clean_file, row.names = FALSE)
  } else {
    d <- read.csv(clean_file, stringsAsFactors = FALSE)
  }
  add_labels(d)
}

n_cells_present <- function(d) length(unique(d$cell))

# Use the 3-way factorial model only if all eight combinations are present.
# With a missing cell, the 3-way interaction cannot be estimated.
model_formula <- function(d) {
  if (n_cells_present(d) == 8) {
    distance_in ~ A * B * C
  } else {
    distance_in ~ A * B + A * C + B * C
  }
}

fit_experiment_model <- function(d) lm(model_formula(d), data = d)