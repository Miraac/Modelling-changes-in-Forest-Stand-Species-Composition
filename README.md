# Modelling Changes in Forest Stand Species Composition

[ArcGIS Online app](https://experience.arcgis.com/experience/77eb0c0a9d0e4673a8be15ec6cdbd484)

[![Language](https://img.shields.io/badge/Languages-Python%20%7C%20R-blue)](https://www.python.org/)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)

## Overview

This repository contains a comprehensive analysis of changes in forest stand species composition across the Katowice Regional Directorate of State Forests (RDLP Katowice) between 2015 and 2025. The project integrates spatial forest inventory data, geospatial analysis, and machine learning techniques to model and predict shifts in coniferous and deciduous tree species distribution.

**Key Focus:** Understanding and predicting changes in the share of coniferous species (`udz_ig_d`) in forest stands using forest inventory data.

## Project Background

This is a postgraduate research project that demonstrates:

- Spatial data integration and matching across multi-year forest inventory datasets
- Feature engineering from categorical and continuous forest attributes
- Principal Component Analysis (PCA)
- Latent Class Analysis (LCA) for forest structure classification
- Predictive modeling using machine learning (classification and regression approaches)

## Data Sources

Due to the volume of data, only data from Kluczbork and Olesno forest dictrict were added to the repository allowing for testing the operation of the scripts.
The geodatabase contains the results from stages 2 and 6 required for the next steps.

**Primary Data:** Forest Management Portal (BDL - Baza Danych Leśnych)

- **Geographic Scope:** All forest compartments within RDLP Katowice
- **Temporal Coverage:** 2015, 2017, 2019, 2021, 2023, 2025 (6 survey years across 10-year period)
- **Data Format:** Text files (attributes) + Shapefile (geometry)

**Key Data Tables:**

- `f_subarea` – Forest subarea attributes (site type, soil, silviculture, damage)
- `f_arod_storey` – Storey-level structure (density, mixture, stand-density index)
- `f_storey_species` – Species composition by storey (used to derive dominant species, coniferous share)

## Project Structure

```text
├── data/
│   ├── bdl_data/              # Data from BDL (test data from Kluczbork and Olesno forest dictrict)
│   └── data.gdb/              # Geodatabase with processing data (test data kato_2 and kato_6)
│  
├── docs/                       # Technical documentation for each pipeline step
│   ├── 1_data_integration.md
│   ├── 2_spatial_matching.md
│   ├── 3_feature_engineering.md
│   ├── 4_pca.md
│   ├── 5_lca.md
│   ├── 6_clear_unstable_subdivisions.md
│   └── 7_predictive_analysis.md
│
├── scripts/                    # Analysis scripts (Python notebooks & R scripts)
│   ├── 1_data_integration.ipynb
│   ├── 3_feature_engineering.ipynb
│   ├── 4_pca.ipynb
│   ├── 5.1_lca_struct.R
│   ├── 5.2_lca_site.R
│   ├── 6_filter_unstable_subdivisions.ipynb
│   └── 7_predictive_analysis_B.ipynb
│
└── README.md                   # This file
```

## Analysis Pipeline

The analysis follows a structured 7-step workflow:

### **Step 1: Data Integration** ([📄 Docs](docs/1_data_integration.md))

Imports forest inventory data from the BDL portal and merges site, soil, silvicultural, and damage attributes with forest subarea geometry. Applies filters for relevant area types and derives species-composition attributes.

### **Step 2: Spatial Matching** ([📄 Docs](docs/2_spatial_matching.md))

Establishes one-to-one relationships between forest stands across different years using spatial join operations in ArcGIS Pro. Compensates for changing compartment boundaries.

### **Step 3: Feature Engineering** ([📄 Docs](docs/3_feature_engineering.md))

Aggregates categorical variables (soil types, habitat types) into meaningful groups and creates interaction variables describing forest structure. Removes non-analytical fields.

### **Step 4: Principal Component Analysis** ([📄 Docs](docs/4_pca.md))

PCA was used only in A Approach predictive analysis not included in this repository. It is not necessary to perform this step.
Exploratory dimensionality reduction applied to continuous and categorical variables. Produces 5 principal components for initial pattern recognition.

### **Step 5: Latent Class Analysis** ([📄 Docs](docs/5_lca.md))

Identifies forest stand typologies based on structural and site characteristics. Conducts separate LCA analyses for stand structure and site-based classification.

### **Step 6: Unstable Subarea Filtering** ([📄 Docs](docs/6_clear_unstable_subdivisions.md))

Removes forest stands with inconsistent or unreliable classifications across time periods to ensure analysis of comparable units.

### **Step 7: Predictive Analysis** ([📄 Docs](docs/7_predictive_analysis.md))

Implements machine learning models to predict changes in coniferous species share over the 10-year period.

- **Classification Model:** Binary prediction of whether any change will occur
- **Regression Model:** Continuous prediction of change magnitude

## Key Technologies & Libraries

- **Python:** Jupyter notebook, libraries for analysis and working with data
- **R:** Latent Class Analysis, statistical modeling
- **Geospatial:** ArcGIS Pro (spatial operations), Shapefile handling
- **Machine Learning:** Random Forest

## How to Use This Repository

1. **Understand the Project:** Start with the overview documentation in `docs/`
2. **Explore the Data Pipeline:** Follow the numbered steps in `scripts/` in sequence
3. **Reproduce the Analysis:** Execute notebooks in order; detailed docstrings explain each step
4. **Adapt for Your Context:** Modify data sources or models for other forest regions/time periods

## Requirements

- ArcGIS Pro (for spatial matching operations in Step 2)
- Python 3.13+ with scientific stack
- R with LCA and statistical packages
- Jupyter Notebook or JupyterLab for running `.ipynb` files
- Original BDL forest inventory data for your analysis area

## Citation

If you use this work in your research, please cite:

```text
[Michał Mandziuk] (2026). Modelling Changes in Forest Stand Species Composition.
```
