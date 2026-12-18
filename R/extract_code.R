# ==============================================================================
# CIM 2026/2027 - Extract Clean .R Code Appendix Scripts from .Rmd Files
# ==============================================================================
# Run this script from the CIM2026 project root after all .Rmd files are final.
# It uses knitr::purl() to generate clean .R files in output/code_appendix/
# ready to be included in Overleaf via \lstinputlisting{...}.

library(knitr)

dir.create("output/code_appendix", recursive = TRUE, showWarnings = FALSE)

rmd_files <- c(
  "Project1_nassCDS.Rmd",
  "Project2_Computers.Rmd",
  "Project3_Titanic_GSS_Decathlon.Rmd"
)

for (rmd in rmd_files) {
  if (!file.exists(rmd)) {
    warning("File not found, skipping: ", rmd)
    next
  }
  out_r <- file.path("output/code_appendix", sub("\\.Rmd$", ".R", rmd))
  knitr::purl(input = rmd, output = out_r, documentation = 1L)
  message("Extracted: ", out_r)
}

message("All R code appendix scripts are in output/code_appendix/.")
