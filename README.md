# Cluster Analysis in R: Hierarchical, K-Means and PAM on NBA Players, Customer Spending and Cake Recipes

> Hands-on clustering workflows - from Euclidean distance between two players to choosing the number of clusters - applied to sports, retail and recipe data.

**Language:** R / R Markdown  
**Author:** Stephen Austine  
**Focus:** Applied clustering examples

## Table of contents

- [Overview](#overview)
- [Key features](#key-features)
- [Results & figures](#results--figures)
- [Notebooks](#notebooks)
- [Repository structure](#repository-structure)
- [File guide](#file-guide)
- [Data](#data)
- [Requirements & setup](#requirements--setup)
- [How to reproduce](#how-to-reproduce)
- [Author](#author)
- [License](#license)

## Overview

This project explores a range of clustering methods: distance computation and the importance of scaling, hierarchical clustering with different linkage methods, k-means with the elbow method, PAM (k-medoids) with silhouette widths, and applied segmentation case studies.

The applied examples include analysis of **NBA player performance** (building an overall performance metric and clustering players) and segmentation of **customer spending** (mixed numeric and categorical variables).

## Key features

- A step-by-step workflow from distance -> dendrogram -> cut tree -> elbow -> silhouette using a small dataset of player positions.
- Comparison of complete, single and average linkage on the same distance matrix.
- Elbow method with total within-cluster sum of squares, and silhouette plots for k = 2 and k = 3 (PAM).
- NBA examples: overall performance metric (points, rebounds, assists), standardisation, correlation matrix, number of clusters and cluster profiles.

## Results & figures

> **About the figures.** All figures were produced by running the code in this repository (or are taken from the rendered HTML reports it contains).

### Hierarchical clustering

![The same 12 observations clustered with complete, single and average linkage](images/dendrograms_complete_single_average_linkage.png)

*The same 12 observations clustered with complete, single and average linkage.*

![The same dendrogram with branches coloured by cluster after cutting the tree](images/dendrogram_cut_into_clusters.png)

*The same dendrogram with branches coloured by cluster after cutting the tree.*

### Choosing and validating the number of clusters

![Elbow plot: total within-cluster sum of squares against k; the curve bends around k = 2-3](images/kmeans_elbow_plot.png)

*Elbow plot: total within-cluster sum of squares against k; the curve bends around k = 2-3.*

![PAM silhouette plots for k = 2 (average width 0](images/pam_silhouette_k2_k3.png)

*PAM silhouette plots for k = 2 (average width 0.42) and k = 3 (0.35).*

### Cluster assignments in the scatter plane

![k = 2 partition of the players](images/kmeans_clusters_k2.png)

*k = 2 partition of the players.*

![k = 3 partition of the players](images/kmeans_clusters_k3.png)

*k = 3 partition of the players.*

![k = 4 partition of the players](images/kmeans_clusters_k4.png)

*k = 4 partition of the players.*

## Notebooks

| Notebook | Focus |
|---|---|
| `Lab_06_Cluster_Analysis.Rmd` | Clustering walkthrough: distances, scaling, hclust, dendextend, k-means, PAM, silhouettes, and customer segmentation (`customers_spend.csv`). |
| `Clustering_Cake_Ingredients.Rmd` | Recipe ingredient data: preprocessing, distance matrix, hierarchical/k-means clustering, and interpretation. |
| `Multivariate_Clustering_Classwork.Rmd` | Examples using `cluster.datasets` and `factoextra`. |
| `NBA_Players_Clustering_Endsem.Rmd` | NBA overall performance metric and cluster analysis. |
| `NBA_Players_Performance_Alternative_Solution.Rmd` | An alternative NBA analysis using hierarchical clustering with `dendextend`. |

## Repository structure

```text
Cluster-Analysis-Hierarchical-KMeans-PAM-NBA-Players-Customers-Cake-Recipes-in-R/
├── data/
│   └── README.md
├── images/
│   ├── dendrogram_cut_into_clusters.png
│   ├── dendrograms_complete_single_average_linkage.png
│   ├── kmeans_clusters_k2.png
│   ├── kmeans_clusters_k3.png
│   ├── kmeans_clusters_k4.png
│   ├── kmeans_elbow_plot.png
│   └── pam_silhouette_k2_k3.png
├── notebooks/
│   ├── Clustering_Cake_Ingredients.Rmd
│   ├── Lab_06_Cluster_Analysis.Rmd
│   ├── Multivariate_Clustering_Classwork.Rmd
│   ├── NBA_Players_Clustering_Endsem.Rmd
│   └── NBA_Players_Performance_Alternative_Solution.Rmd
└── install_packages.R
```

## File guide

| File | Description |
|---|---|
| `notebooks/Clustering_Cake_Ingredients.Rmd` | Cake-ingredient clustering analysis. |
| `notebooks/Lab_06_Cluster_Analysis.Rmd` | Complete clustering tutorial. |
| `notebooks/Multivariate_Clustering_Classwork.Rmd` | Multivariate clustering examples. |
| `notebooks/NBA_Players_Clustering_Endsem.Rmd` | NBA performance metric and clustering. |
| `notebooks/NBA_Players_Performance_Alternative_Solution.Rmd` | Alternative NBA clustering analysis. |

## Data

The NBA notebooks read `nba_players_2023.csv` and the customer-segmentation section reads `customers_spend.csv`; neither file is included. The hierarchical-clustering figures above use the small simulated data embedded in the notebook and are fully reproducible.

## Requirements & setup

* R >= 4.2 (RStudio recommended) and, for the notebooks, `rmarkdown`/`knitr`
* CRAN packages used by this repository:

```r
source("install_packages.R")
```

The package list was detected automatically from the `library()` / `require()` calls in the code (`cluster, cluster.datasets, corrplot, dendextend, dplyr, dummy, factoextra, ggdendro, ggplot2, plotly, purrr, reshape2, tidyverse`).

## How to reproduce

1. Clone the repository and open the folder in RStudio (or start R in the project root).
2. Install the packages with `source("install_packages.R")`.
3. Put any required data file in `data/` and update the `read.csv()` / `read_excel()` path near the top of the script or notebook (the original paths pointed to a local computer).
4. Run a script with `source("scripts/<file>.R")` or knit a notebook with `rmarkdown::render("<notebook>.Rmd")`.

## Author

Created and maintained by **Stephen Austine**.

Some scripts may contain local file paths that need updating for your environment.

## License

This project is available under the [MIT License](LICENSE). You are free to use, modify, and distribute this code under its terms. If you find it useful, please star this repository and reference it in your work:

<https://github.com/Stephen-Austine/Cluster-Analysis-Hierarchical-KMeans-PAM-NBA-Players-Customers-Cake-Recipes-in-R>
