# Cyberattack Impact on Healthcare Expenses

**Difference-in-Differences (DiD) Analysis**

---

## Overview

This project studies whether the 2020 Blackbaud ransomware cyberattack increased operating expenses for affected hospitals.

In May 2020, Blackbaud — a major software provider for healthcare and nonprofit organizations — experienced a ransomware attack that exposed sensitive data. Several healthcare institutions were affected.

**Research Question:**
Did hospitals affected by the Blackbaud cyberattack experience higher expenses after the attack compared to unaffected hospitals?

---

## Data

* **Sample:** 59 hospitals
* **Period:** 2017–2020 (4 years)
* **Total observations:** 236

### Groups

* **Treated group:** 25 hospitals affected by the cyberattack
* **Control group:** 34 hospitals not affected

### Time Periods

* **Pre-period:** 2017–2019
* **Post-period:** 2020

### Outcome Variable

* Annual hospital operating expenses
* Log transformation used for percentage interpretation

---

## Descriptive Statistics

### Mean Expenses by Group

| Treated | Post | Observations | Mean Expense ($) |
| ------- | ---- | ------------ | ---------------- |
| 0       | 0    | 90           | 297,651,768      |
| 0       | 1    | 30           | 323,493,679      |
| 1       | 0    | 87           | 1,069,429,354    |
| 1       | 1    | 29           | 1,240,290,708    |

### Initial Observations

* Treated hospitals are larger on average than control hospitals.
* Both groups saw higher expenses in 2020.
* The increase appears larger for treated hospitals.

Because hospitals differ in size, fixed effects are required for proper estimation.

---

## Methodology

### Difference-in-Differences (DiD)

DiD compares:

* The change in expenses for treated hospitals (before vs. after 2020)
* The change in expenses for control hospitals (before vs. after 2020)

This removes common time effects.

### Final Model Specification

Two-way fixed effects model:

```
log(Expense_it) = β(Treated_i × Post_t) + Hospital FE + Year FE + ε_it
```

* **Hospital fixed effects** control for time-invariant hospital characteristics (such as size).
* **Year fixed effects** control for common shocks affecting all hospitals.

The interaction term is the treatment effect.

---

## Parallel Trends Test

Before using DiD, we test the key assumption:

> Treated and control hospitals must follow similar trends before the attack.

### Pre-Trend Regression Result

| Term           | Estimate | p-value |
| -------------- | -------- | ------- |
| Year × Treated | 0.1038   | 0.692   |

### Interpretation

The interaction is **not statistically significant** (p = 0.692).

This suggests there is no evidence of different pre-trends between treated and control hospitals.

Therefore, the parallel trends assumption appears valid.

---

## Main Results

### Two-Way Fixed Effects DiD

| Term                   | Estimate | Std. Error | p-value |
| ---------------------- | -------- | ---------- | ------- |
| Treatment Effect (DiD) | 0.186    | 0.098      | 0.060   |

### Interpretation

The coefficient is 0.186.

Because the dependent variable is in logs:

* exp(0.186) − 1 ≈ 20%

**Result:**
Hospitals affected by the Blackbaud cyberattack experienced approximately a **20% increase in expenses in 2020**, relative to unaffected hospitals.

### Statistical Significance

* p-value = 0.060
* Significant at the 10% level
* Marginally insignificant at the 5% level

This indicates moderate evidence of a positive financial impact.

---

## Visualizations

### Figure 1: Parallel Trends

![Parallel Trends](figures/parallel_trends.png)

Shows average expenses from 2017–2020 for treated and control hospitals.
Pre-2020 trends appear similar.

### Figure 2: Difference-in-Differences

![DiD Visualization](figures/did_visualization.png)

Shows before-and-after comparison for both groups.

---

## Project Structure

```
├── README.md
├── code/
│   └── analysis.R
├── data/
│   └── healthcare_expenses.csv
├── results/
│   ├── descriptive_statistics.csv
│   └── did_estimates.csv
└── figures/
    ├── parallel_trends.png
    └── did_visualization.png
```

---

## Replication

### Requirements

* R (≥ 4.0)
* Packages:

  * tidyverse
  * fixest
  * broom

### Run Analysis

```r
install.packages(c("tidyverse", "fixest", "broom"))
source("analysis.R")
```

Outputs:
* Figures in `figures/`

---

## Limitations

1. Only one post-treatment year (2020)
2. Small sample (55 hospitals)
3. COVID-19 also occurred in 2020, which may affect expenses
4. Results capture short-run effects only

Future research could include additional post-treatment years.

---

## Conclusion

The analysis indicates that the Blackbaud cyberattack increased hospital operating expenses by approximately 20% in 2020 for affected hospitals.

While the effect is economically meaningful, statistical significance is moderate. Results should be interpreted with caution due to the short post-treatment window and possible confounding factors such as COVID-19.

---

