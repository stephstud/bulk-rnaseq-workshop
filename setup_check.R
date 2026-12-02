# Pre-workshop setup check
# Introduction to Bulk RNA-seq Analysis
#
# Run this entire script in RStudio before the workshop. It checks your R
# version and confirms every required package is installed and loadable.

cat("R version:", R.version.string, "\n")
if (getRversion() < "4.6.0") {
  cat("WARNING: please update R to version 4.6.0 or later before the workshop.\n")
} else {
  cat("R version OK.\n")
}

required_packages <- c(
  "ggplot2", "tidyr", "pheatmap", "patchwork", "ggrepel", "RColorBrewer",
  "circlize", "matrixStats", "scales", "tmod", "renv", "workflowr",
  "edgeR", "limma", "rtracklayer", "Rsubread", "ComplexHeatmap", "Glimma",
  "clusterProfiler", "enrichplot", "org.Hs.eg.db"
)

cat("\nChecking required packages...\n")
installed <- sapply(required_packages, requireNamespace, quietly = TRUE)
missing <- names(installed)[!installed]

if (length(missing) == 0) {
  cat("\nAll required packages are installed. You're ready for the workshop!\n")
} else {
  cat("\nThe following packages are missing or failed to load:\n")
  cat(paste0(" - ", missing, collapse = "\n"), "\n")
  cat("\nSee the installation instructions and re-run the relevant install command(s), then run this script again:\n")
  cat("https://stephstud.github.io/bulk-rnaseq-workshop/installation.html\n")
}
