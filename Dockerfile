FROM bioconductor/bioconductor_docker:RELEASE_3_19

RUN Rscript -e "install.packages(c('ggplot2', 'rmarkdown'), repos='https://cloud.r-project.org')"

RUN Rscript -e "BiocManager::install(c('GEOquery', 'limma', 'fgsea'), ask=FALSE, update=FALSE)"

WORKDIR /work
