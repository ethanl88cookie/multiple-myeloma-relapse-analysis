# Transcriptomic Analysis of Multiple Myeloma Relapse

**Author:** Ethan Lin

## Project Overview

This project investigates changes in gene expression between newly diagnosed and relapsed multiple myeloma using paired patient samples. The analysis focuses on five immunotherapy target genes: TNFRSF17 (BCMA), GPRC5D, FCRL5, SLAMF7, and CD38.

## Dataset

- Source: NCBI Gene Expression Omnibus (GEO)
- Accession: GSE77539
- Samples: 34 samples from 17 matched patient pairs
- Platform: Affymetrix Human Gene 1.0 ST Array
- Dataset: https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE77539

## Workflow

1. Data acquisition using GEOquery
2. Metadata preprocessing and quality control
3. Principal component analysis
4. Gene annotation and filtering
5. Paired differential expression using limma
6. Immunotherapy target gene analysis
7. Hallmark gene set enrichment analysis using fgsea
8. CAMERA sensitivity analysis
9. Results visualization and export

## Key Findings

- 18,405 unique genes were analyzed.
- No genes reached genome-wide FDR significance.
- SLAMF7 expression decreased by approximately 20.37% at relapse (panel FDR = 0.031).
- Ranked GSEA identified 30 significant Hallmark gene sets.
- No pathways remained significant in the correlation-adjusted CAMERA analysis.

These findings are exploratory and require independent experimental validation.

## Software Requirements

- R 4.4.1
- GEOquery 2.72.0
- limma 3.60.6
- ggplot2 4.0.3
- fgsea 1.30.0
- rmarkdown 2.31
  
## Installation

The analysis was performed using R 4.4.1.

Install the required packages in R:

```r
install.packages(c("BiocManager", "ggplot2", "rmarkdown"))

BiocManager::install(
  c("GEOquery", "limma", "fgsea"),
  ask = FALSE,
  update = FALSE
)
```

## Running the Analysis

Open MM_Relapse_Analysis.Rmd in RStudio and select Knit to HTML.

Alternatively, run the following in R:

```r
rmarkdown::render("MM_Relapse_Analysis.Rmd")
```

The pipeline automatically retrieves the public gene expression dataset and Hallmark gene sets. Results are exported to the results directory.

## Reproducibility

A Dockerfile is provided as a reproducible environment specification. Exact package versions from the original analysis are documented in results/session_info.txt. The workflow was successfully executed in Docker using WSL2 and reproduced all nine summary metrics from the original RStudio analysis.
