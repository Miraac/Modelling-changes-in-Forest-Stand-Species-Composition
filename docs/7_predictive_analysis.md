# Step 7: Predictive Analysis B (Lag-Free Approach)

## Process Overview

The last stage of research in which work was carried out aimed at obtaining information using machine learning models.
This step documents B approach to predictive modeling of changes in forest stand structures using a **lag-free approach** (no historical time lags are included in the features).

The analysis implements **two separate, independent predictive models** trained on the exact same dataset to analyze changes in the share of coniferous species (`udz_ig_d`) between 2015 and 2025:

1. **Classification Model:** Predicts whether a forest stand will experience any change in its coniferous share (binary classification).
2. **Regression Model:** Predicts the continuous value of the change magnitude over the 10-year period

Both models were created independently of each other, so their indications do not always have to coincide.

---

## Data Pipeline & Feature Engineering

### 1. Data Loading and Target Transformation

- `delta_10`: Absolute change in the share of coniferous species over 10 years (`udz_ig_d_2025 - udz_ig_d_2015`).
- `change_flag`: A binary variable indicating whether a change occurred (`1` for any change where `delta_10 != 0`, `0` for completely stable stands).

### 2. Predictor Variables (Features)

A set of 15 features describing the forest state and stand structure was selected for training both models. This includes inventory-derived variables and LCA-derived latent class indicators (`LCs` and `LCg`).

- **Forest Inventory Features:** `wiek_d`, `usz_d`, `zadrzew_d`, `zadrzew_p`, `za_zw`, `zwarcie_d`, `bonitacja`
- **LCA-derived class indicators:** `LCs1`, `LCs2`, `LCs3`, `LCs4`, `LCg1`, `LCg2`, `LCg3`, `LCg4`

## Methodology and Models

### Model I: Classification (Random Forest Classifier)

An independent model trained to classify forest stand stability (change vs. no change).

- **Algorithm:** `RandomForestClassifier` (200 estimators, max depth = 8, min samples leaf = 20).
- **Data Split:** 80% train, 20% test (proportions maintained based on the base year 2015).

### Model II: Regression (Random Forest Regressor)

An independent model trained on the entire dataset to predict the continuous `delta_10` value directly.

- **Algorithm:** `RandomForestRegressor` (200 estimators, max depth = 8, min samples leaf = 10).
- **Data Split:** 80% train, 20% test.

## Explainable AI (XAI) - SHAP Analysis

To interpret the underlying mechanics of the models and investigate feature impact, a SHAP (*SHapley Additive exPlanations*) analysis was incorporated:

1. **Summary Plot:** Illustrates the global impact of each feature on predicting the magnitude of the trend change (saved to `charts/trend_history_vs_regression_shap.png`).
2. **Dependence Plot:** Provides a detailed analysis of how the stand age (`wiek_d`) affects the model's behavior.
