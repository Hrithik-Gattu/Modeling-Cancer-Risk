# Modeling Cancer Risk: Genes vs. Habits

**Does cancer come more from the genes we inherit, or from the way we live?**

This project uses real adult health survey data from the CDC (National Health Interview Survey) and three machine learning models to compare how **family history** (genetics) and **daily lifestyle habits** (smoking, alcohol, weight, diet, and exercise) relate to cancer risk.

---

## Repository Structure

```text
Modeling-Cancer-Risk/
├── cancer_risk_dataset.zip   # Cleaned CDC survey dataset used by the notebook
├── results.zip               # Generated charts, CSV tables, and summary.txt
├── raw_data/                 # Source CDC survey files
└── README.md                 # Project overview and instructions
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

1. Open the modeling notebook in **Google Colab**.
2. Confirm `GITHUB_URL` in **Step 1** points to `https://github.com/Hrithik-Gattu/Modeling-Cancer-Risk.git`.
3. Click **`Runtime` -> `Run all`** (takes ~2–5 minutes).
4. Use the interactive sliders in **Step 8** to test custom profiles.
5. Download `results.zip` at the end of the run to access all high-resolution charts and summary tables.

---

## Generated Outputs (`results.zip`)

| File | Description |
| :--- | :--- |
| `1_model_scorecard.csv` | ROC AUC and accuracy scores for all 3 models vs. baseline |
| `2_four_groups.csv` | Actual vs. predicted and age-55 risk across the 4 main groups |
| `3_detailed_combinations.csv` | Breakdown across 24 combinations of family history, smoking, BMI, and exercise |
| `4_by_relatives.csv` | Cancer rates grouped by number of relatives with cancer (`0`, `1`, `2`, `3+`) |
| `5_what_if_woman_age55.csv` / `man` | Single-factor what-if simulations at age 55 |
| `6_factor_importance.csv` | Permutation importance share (%) for every input feature |
| `7_logistic_odds_ratios.csv` | Logistic regression odds multipliers per +1 step |
| `8_risk_level_check.csv` | Validation of simple Low/Medium/High risk buckets |
| `9_experiment2_scorecard.csv` | Multi-year habit-only model performance |
| `10_experiment2_what_if.csv` | Multi-year what-if risk simulation |
| `chart1` – `chart6` (`.png`) | High-resolution charts for display boards and reports |
| `summary.txt` | Complete plain-text log of all tables and metrics |

---

## Key Caveats & Disclaimer

* **Correlation, Not Causation:** These models identify statistical patterns in observational CDC survey data and do not prove medical cause and effect.
* **Reverse Causation in Former Smokers:** "Quit smoking" can appear higher-risk in survey snapshots because many adults stop smoking *after* receiving a cancer diagnosis.
* **Educational Use Only:** This project is built for scientific research and education—it is **not** a clinical diagnostic tool or medical advice.

---

*This is for informational purposes only. For medical advice or diagnosis, consult a professional. AI responses may include mistakes.*
