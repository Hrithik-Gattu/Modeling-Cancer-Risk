# Modeling Cancer Risk: Genes vs. Habits

**8th Grade Science Fair — BASIS Plano**  
**Team:** Ayush Chowhan · Hrithik Gattu · Ashwathkumaran Thilak 

**Does cancer come more from the genes we inherit, or from the way we live?**

## Overview

Knowing whether inherited family history or daily lifestyle habits better predicts cancer risk can help people and doctors make smarter decisions about early screening. Using machine learning on **342,964 U.S. adult records** from public **CDC health surveys** (`cancer_risk_dataset.csv`), this project builds and compares three interpretable models—**Decision Tree**, **Logistic Regression**, and **Random Forest**—to isolate the effects of age, genetics, and modifiable habits without guessing any missing answers.

- **Experiment 1 (Genes vs. Habits — 2015 NHIS Cohort):** Filters to the **2015 National Health Interview Survey** (the survey year with detailed family cancer history questions), analyzing **29,285 adults** with complete records across 11 features. Lifestyle habits (smoking, alcohol, BMI, exercise, and diet) are combined into a **0–8 score** to compare four groups: *Neither*, *Habits only*, *Family history only*, and *Both*.
- **Experiment 2 (Multi-Year Habit Validation — 2015–2025):** Tests whether lifestyle patterns hold across a much larger population by analyzing up to **150,000 adults** across all available CDC survey years using 6 core features (`Age`, `Gender`, `Smoking`, `Alcohol_Use`, `Obesity`, and `Physical_Activity`).

---
## Key Findings (Experiment 1 — 2015 NHIS Cohort)

- **Strong Predictive Performance:** All three models achieved ROC AUC scores between **0.784 and 0.800** on the held-out 25% test set and closely matched actual survey cancer rates (**0.95 Spearman rank agreement**).
- **Age Is the Dominant Factor:** Age alone accounted for roughly **91%** of the models' predictive skill.
- **Standardized Age-55 Comparison:** Holding age constant at **55** reveals how family history and habits compare side by side:
  - **Neither (Healthy Habits, No Family History):** `5.6%` predicted risk
  - **Unhealthy Habits Only:** `5.7%` predicted risk
  - **Family History Only:** `10.9%` predicted risk *(risk increased further with each additional affected relative)*
  - **Both Family History & Unhealthy Habits:** `11.5%` predicted risk *(more than double the baseline group)*

---

## Repository Structure

```text
Modeling-Cancer-Risk/
├── cancer_risk_model_github.ipynb   # Main 11-step ML notebook
├── cancer_risk_dataset.zip          # Cleaned CDC survey data
├── results.zip                      # Charts, tables, and summary
├── raw_data/                        # Original survey files
└── README.md                        # Project guide
```

---

## How It Works (Notebook Pipeline)

The modeling notebook runs an 11-step analysis pipeline:

1. **Automated Data Download:** Downloads and extracts `cancer_risk_dataset.zip` directly from this GitHub repository into `cancer_project/`.
2. **Initial Exploration:** Loads the survey dataset, checks overall cancer prevalence, and validates a baseline `Risk_Level` score (Low, Medium, High).
3. **Experiment 1 Filtering (NHIS 2015):** Isolates complete records from the 2015 NHIS survey—the only survey year containing family cancer history—across 11 demographic, genetic, and lifestyle features.
4. **Train / Test Split:** Splits participants 75% for training and 25% for testing using stratified sampling (`random_state=42`) so both sets reflect the same cancer rate.
5. **Model Training & Scoring:** Trains three classifiers and evaluates them using **ROC AUC** (to avoid misleading accuracy on imbalanced survey classes):
   * **Decision Tree** (`max_depth=4`, `min_samples_leaf=200`)
   * **Logistic Regression** (with `StandardScaler`)
   * **Random Forest** (`300` trees, `max_depth=8`, `min_samples_leaf=50`)
6. **Group & Same-Age Comparisons:** Compares actual and predicted rates across four groups (*Neither*, *Habits only*, *Family history only*, and *Both*), including a standardized **age-55 simulation** so age differences do not skew the comparison.
7. **What-If Simulation:** Tests how adding single risk factors (such as 1+ relatives with cancer, daily smoking, obesity, or inactivity) shifts predicted risk for a healthy 55-year-old baseline adult.
8. **Interactive Live Demo:** Includes Google Colab sliders and dropdowns so science fair visitors can customize an age, family history, and lifestyle profile to view live predictions across all three models.
9. **Model Agreement & Feature Importance:** Checks rank consistency across models using **Spearman correlation**, calculates **permutation importance**, extracts logistic regression odds multipliers, and plots the top 3 levels of the Decision Tree.
10. **Experiment 2 (Multi-Year Validation):** Repeats the habit-only analysis across all available survey years (up to 150,000 participants) to verify that lifestyle findings hold beyond 2015.
11. **Export Results:** Saves all charts (`.png`), data tables (`.csv`), and `summary.txt` into `cancer_project/results/` and packages them into `results.zip`.

---

## Quick Start (Google Colab)

1. Click the Open in Colab badge above (or open cancer_risk_model_github.ipynb in Google Colab).
2. Click Runtime → Run all.
3. Step 1 automatically downloads cancer_risk_dataset.zip from main, extracts cancer_risk_dataset.csv into cancer_project/, runs all 11 steps, and saves results.zip inside cancer_project/results/.

---

## Generated Outputs (`results.zip`)

Running the notebook produces **17 files** (10 CSV tables, 6 high-resolution PNG charts, and 1 plain-text summary) inside `cancer_project/results/`:

- **Tables (`.csv`):**
  - `1_model_scorecard.csv` — Test-set ROC AUC and performance metrics for all three models
  - `2_four_groups.csv` — Actual vs. predicted cancer prevalence across the four risk groups
  - `3_detailed_combinations.csv` — Granular subgroup breakdown (`n >= 30`) across habit scores and family history
  - `4_by_relatives.csv` — Risk progression by number of relatives with cancer
  - `5_what_if_woman_age55.csv` & `5_what_if_man_age55.csv` — Standardized age-55 counterfactual risk tables
  - `6_factor_importance.csv` — Permutation feature importance rankings
  - `7_logistic_odds_ratios.csv` — Interpretable odds multipliers from Logistic Regression
  - `8_risk_level_check.csv` — Validation of baseline survey risk tiers
  - `9_experiment2_scorecard.csv` & `10_experiment2_what_if.csv` — Multi-year habit-only validation results
- **Visualizations (`.png`) & Summary (`.txt`):**
  - `chart1_four_groups_actual_vs_models.png` — Actual survey rates vs. model predictions by group
  - `chart2_four_groups_same_age.png` — Age-55 standardized risk comparison across the four groups
  - `chart3_what_if_simulation.png` — Age-55 woman and man what-if risk comparison
  - `chart4_factor_importance.png` — Feature importance bar chart
  - `chart5_decision_tree.png` — Visual decision rules for the top 3 levels of the Decision Tree
  - `chart6_risk_level_check.png` — Baseline risk tier calibration plot
  - `summary.txt` — Automated plain-text summary of key metrics and findings
---

## Key Caveats & Disclaimer

* **Correlation, Not Causation:** These models identify statistical patterns in observational CDC survey data and do not prove medical cause and effect.
* **Reverse Causation in Former Smokers:** "Quit smoking" can appear higher-risk in survey snapshots because many adults stop smoking *after* receiving a cancer diagnosis.
* **Educational Use Only:** This project is built for scientific research and education—it is **not** a clinical diagnostic tool or medical advice.

---

*This is for informational purposes only. For medical advice or diagnosis, consult a professional. AI responses may include mistakes.*
