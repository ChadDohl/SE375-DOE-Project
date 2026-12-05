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

source("code/config.R")

# Linear regression and ANOVA: one model, one set of tests, one useful graph.
source("code/config.R")
df <- load_clean()
fit <- fit_experiment_model(df)
sm <- summary(fit)

# lm() summary gives a t-test for each individual model coefficient.
# drop1(..., test="F") gives the ANOVA partial F-test for each term.
# Every term has one degree of freedom, so F = t^2 and the p-values agree.
anova_terms <- drop1(fit, test = "F")
anova_table <- data.frame(
  term = rownames(anova_terms),
  df = anova_terms$Df,
  F_value = anova_terms$F,
  p_value = anova_terms$`Pr(>F)`,
  row.names = NULL
)
anova_table <- anova_table[anova_table$term != "<none>", ]
anova_table$significant <- anova_table$p_value < ALPHA
write.csv(anova_table, "output/tables/anova_tests.csv", row.names = FALSE)

co <- sm$coefficients
ci <- confint(fit)
effects <- data.frame(
  term = rownames(co),
  coefficient = co[, "Estimate"],
  effect = 2 * co[, "Estimate"],
  ci_low = 2 * ci[rownames(co), 1],
  ci_high = 2 * ci[rownames(co), 2],
  t_value = co[, "t value"],
  p_value = co[, "Pr(>|t|)"],
  row.names = NULL
)
effects <- effects[effects$term != "(Intercept)", ]
effects$significant <- effects$p_value < ALPHA
write.csv(effects, "output/tables/lm_effects.csv", row.names = FALSE)

# Save a short report with the key results.
capture.output({
  cat("DESIGN CELL COUNTS\n")
  print(table(df$cell))
  cat("\nLINEAR REGRESSION (lm)\n")
  print(sm)
  cat("\nANOVA PARTIAL F-TESTS (drop1)\n")
  print(anova_table, row.names = FALSE)
  cat("\nTWICE THE CODED COEFFICIENT (inches; not a simple average effect with the empty cell)\n")
  print(effects, row.names = FALSE)
  cat("\nModel formula:\n")
  print(formula(fit))
  cat("\nR-squared:", round(sm$r.squared, 3),
      " Adjusted R-squared:", round(sm$adj.r.squared, 3),
      " Residual standard error:", round(sm$sigma, 3), "in\n")
}, file = "output/tables/lm_anova_report.txt")
cat(readLines("output/tables/lm_anova_report.txt"), sep = "\n")

# Best supporting graph: estimated factor/interaction effects with 95% CIs.
# A confidence interval that does not cross zero corresponds to p < 0.05.
p_effect <- ggplot(effects, aes(x = reorder(term, effect), y = effect)) +
  geom_hline(yintercept = 0, linetype = "dashed", colour = "grey40") +
  geom_pointrange(aes(ymin = ci_low, ymax = ci_high), size = 0.5) +
  coord_flip() +
  labs(title = "Regression effects on launch distance",
       subtitle = "Twice the coded coefficient; 95% confidence intervals",
       x = NULL, y = "Estimated effect (inches)") +
  theme_bw()
ggsave("output/figures/07_lm_anova_effects.png", p_effect,
       width = 8, height = 5, dpi = 220)

# Save model for diagnostics and targeting analysis.
saveRDS(fit, "output/final_model.rds")

#Plots 

# Graph 1: Tension Level vs. Launch Distance
boxplot(distance_in ~ tension_level,
        data = data,
        main = "Effect of Tension on Launch Distance",
        xlab = "Tension Level",
        ylab = "Launch Distance (inches)",
        col = "lightblue")

# Graph 2: Stop Angle vs. Launch Distance
boxplot(distance_in ~ stop_angle_deg,
        data = data,
        main = "Effect of Stop Angle on Launch Distance",
        xlab = "Stop Angle (degrees)",
        ylab = "Launch Distance (inches)",
        col = "lightgreen")

# Graph 3: Projectile vs. Launch Distance
boxplot(distance_in ~ projectile,
        data = data,
        main = "Effect of Projectile on Launch Distance",
        xlab = "Projectile Type",
        ylab = "Launch Distance (inches)",
        col = "lightyellow")

# Graph 4: Stop Level vs. Launch Distance
boxplot(distance_in ~ stop_level,
        data = data,
        main = "Effect of Stop Level on Launch Distance",
        xlab = "Stop Level",
        ylab = "Launch Distance (inches)",
        col = "lightpink")
