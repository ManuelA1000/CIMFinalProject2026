# CIM 2026/2027 — Final Projects (`CIM2026`)

Master in Statistics and Data Science, Hasselt University\
**Submission deadline:** 25/01/2027 at 12:00 (one group email to `ziv.shkedy@uhasselt.be`)\
**Individual oral exams:** 01–03/02/2027

------------------------------------------------------------------------

## Workload Distribution

| Member | Project 1 (`nassCDS`) | Project 2 (`Computers`) | Project 3 (`titanic`, `gss_abortion`, `decathlon`) | Integration Role |
|:---|:---|:---|:---|:---|
| **Person 1** | Q1 (GLM, param boot, boot-$t$) | Q2 (MSE, LOOCV, pred CI) | Q3 (KW, $t_m$, boot/jackknife bias) | Shared setup (`R/00_setup.R`, data scripts, Overleaf template) + final QA & submission |
| **Person 2** | Q2 ($2\times 2$ OR, perm, jackknife) | Q1 (OLS, LRT boot, perm) | Q4 (Cov matrix $\Sigma_0$ vs $\Sigma_1$) | Merge Project 1 (Overleaf report + code check) |
| **Person 3** | Q3 (2-sample prop, param/NP boot) | Q3 (ANOVA, NP/semi-param/perm) | Q1 (1-sample prop, param/NP boot) | Merge Project 2 (Overleaf report + code check) |
| **Person 4** | Q4 (Ratio of means, jackknife/boot) | Q4 (No-intercept, 4-fold CV grid) | Q2 (1-sample $t$, NP/semi-param) | Merge Project 3 (Overleaf report + code check) |

------------------------------------------------------------------------

## Folder Structure

``` text
CIM2026/
├── CIM2026.Rproj
├── R/
│   ├── 00_setup.R                     # Installs missing course packages, sets B and seed
│   └── extract_code.R                 # Extracts clean .R appendix scripts via knitr::purl()
├── Project1_nassCDS.Rmd               # Exact assignment data import + Q1–Q4
├── Project2_Computers.Rmd             # Exact assignment data import + Q1–Q4
├── Project3_Titanic_GSS_Decathlon.Rmd # Exact assignment data import + Q1–Q4
├── figures/
│   ├── figures1/                      # Project 1 figures (upload directly to Overleaf)
│   ├── figures2/                      # Project 2 figures (upload directly to Overleaf)
│   └── figures3/                      # Project 3 figures (upload directly to Overleaf)
└── output/
    └── code_appendix/                 # Auto-generated .R files from knitr::purl()
```

------------------------------------------------------------------------

## How to Work in This Repo

1.  Always open **`CIM2026.Rproj`** in RStudio first so all relative paths work identically on every computer.
2.  Open your project's `.Rmd`, run the top **`setup`** and **`data`** chunks, and work inside your assigned **`# Question X — [Person Y]`** section.
3.  When all `.Rmd` files are finished, run `source("R/extract_code.R")` to generate the clean `.R` files in `output/code_appendix/` for the separate R Code Appendix in Overleaf.

------------------------------------------------------------------------

## Report Checklist (Before Submission)

- [ ] Complete-case analysis (`na.omit()`) used everywhere; `X_i >= 0` checked in Project 1 Q4.
- [ ] Each Main Report PDF is $\le 12$ pages and contains **zero R code**.
- [ ] No data-structure descriptions in the reports — focus directly on the questions.
- [ ] Every question clearly states: statistics of interest, statistical model(s), all resampling algorithms, and full interpretations.
- [ ] Separate R Code Appendix PDF lists the R code for all questions cleanly.
