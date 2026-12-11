# Installs the CRAN packages used in this repository.
pkgs <- c("cluster", "cluster.datasets", "corrplot", "dendextend", "dplyr", "dummy", "factoextra", "ggdendro", "ggplot2", "plotly", "purrr", "reshape2", "tidyverse")
missing <- setdiff(pkgs, rownames(installed.packages()))
if (length(missing)) install.packages(missing)
