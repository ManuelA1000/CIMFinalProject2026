# CIM 2026/2027 — Final Projects (`CIM2026`)

Master in Statistics and Data Science, Hasselt University\
**Submission deadline:** 25/01/2027 at 12:00 (one group email to `ziv.shkedy@uhasselt.be`)\
**Individual oral exams:** 01–03/02/2027

------------------------------------------------------------------------

## Workload Distribution

| Member | Project 1 (`nassCDS`) | Project 2 (`Computers`) | Project 3 (`titanic`, `gss_abortion`, `decathlon`) | Integration Role |
|:--------------|:--------------|:--------------|:--------------|:--------------|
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

## Getting Started & Syncing

### Option 1: GitHub Desktop (Recommended — No Terminal Needed)

No need to install Git separately; GitHub Desktop includes everything built in.

1. **Create a GitHub account & install GitHub Desktop:** Create a free account at [github.com](https://github.com), download [GitHub Desktop](https://desktop.github.com), and sign in.
2. **Clone the repo right away (no invite needed yet):** Go to **File → Clone Repository → URL**, paste `https://github.com/ManuelA1000/CIMFinalProject2026.git`, choose a folder on your computer, and click **Clone**. You can start working locally immediately.
3. **Open in RStudio:** Double-click **`CIM2026.Rproj`** inside the cloned folder.
4. **Get push access:** Send your GitHub username to Manuel so you can be added as a collaborator, and accept the email invite (only needed when you are ready to push your changes back).
5. **Every time you work:**
   - **Before editing:** Click **Fetch origin → Pull origin** in GitHub Desktop so you have everyone's latest changes.
   - **After editing:** Write a short summary (e.g., `Add Project 1 Q2 solution`), click **Commit to main**, then click **Push origin**.

### Option 2: Terminal (For the Nerds)

1. **Clone once:**
   ```bash
   git clone https://github.com/ManuelA1000/CIMFinalProject2026.git
   cd CIMFinalProject2026
   ```
2. **Every time you work:**
   ```bash
   # Before editing: pull latest changes
   git pull origin main

   # After editing: stage, commit, and push
   git add .
   git commit -m "Add Project 1 Q2 solution"
   git push origin main
   ```

------------------------------------------------------------------------

## How to Work in This Repo

1.  Always open **`CIM2026.Rproj`** in RStudio first so all relative paths work identically on every computer.
2.  Open your project's `.Rmd`, run the top **`setup`** and **`data`** chunks, and work strictly inside your assigned **`# Question X — [Person Y]`** section.
3.  If you use an extra R package not yet in `R/00_setup.R`, add its name to `required_packages` in `R/00_setup.R` (it will only auto-install on machines that don't have it yet) and call `library(...)` in your chunk.
4.  Knitting automatically saves each project's plots into `figures/figures1/`, `figures/figures2/`, or `figures/figures3/` for direct upload to Overleaf.
5.  When all `.Rmd` files are finished, run `source("R/extract_code.R")` to generate the 3 clean `.R` files in `output/code_appendix/` for the R Code Appendix in Overleaf.

------------------------------------------------------------------------

## Report Checklist (Before Submission)

- [ ] Complete-case analysis (`na.omit()`) used everywhere; `X_i >= 0` checked in Project 1 Q4.
- [ ] Each Main Report PDF is $\le 12$ pages and contains **zero R code**.
- [ ] No data-structure descriptions in the reports — focus directly on the questions.
- [ ] Every question clearly states: statistics of interest, statistical model(s), all resampling algorithms, and full interpretations.
- [ ] Separate R Code Appendix PDF lists the R code for all questions cleanly.
