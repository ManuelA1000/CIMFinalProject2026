# ==============================================================================
# CIM 2026/2027 - Shared Setup
# ==============================================================================

required_packages <- c(
  "DAAG",       # Project 1: nassCDS
  "Ecdat",      # Project 2: Computers
  "lgrdata",    # Project 3 Q1: titanic
  "stevedata",  # Project 3 Q2-Q3: gss_abortion
  "FactoMineR"  # Project 3 Q4: decathlon
)

missing_pkgs <- required_packages[!vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_pkgs) > 0) {
  install.packages(missing_pkgs)
}

# Standard resampling size & seed
B <- 2000
set.seed(2026)

# Per-project figure folders (for direct upload to Overleaf)
dir.create("figures/figures1", recursive = TRUE, showWarnings = FALSE)
dir.create("figures/figures2", recursive = TRUE, showWarnings = FALSE)
dir.create("figures/figures3", recursive = TRUE, showWarnings = FALSE)
