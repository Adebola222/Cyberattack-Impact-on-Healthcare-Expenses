# Difference-in-Differences: Impact of Blackbaud Cyberattack on Hospital Operating Expenses

## Overview
This project estimates the effect of the 2020 Blackbaud ransomware attack on hospital operating expenses using a difference-in-differences (DiD) approach. The attack affected some hospitals but not others, creating a natural experiment to study the financial impact of cybersecurity breaches in healthcare.

**Research Question:** Did hospitals affected by the Blackbaud cyberattack experience higher operating expenses after the attack compared to unaffected hospitals?

## Data
- **Sample:** 59 hospitals (25 attacked, 34 not attacked)
- **Period:** 2017–2020 (4 years)
- **Observations:** 236 hospital-year
- **Outcome:** Annual operating expenses (log-transformed)

### Mean Expenses by Group
| Group | Pre-Attack (2017–2019) | Post-Attack (2020) | Change |
|-------|------------------------|--------------------|--------|
| Control (Not Attacked) | $297.7M | $323.5M | +$25.8M |
| Treated (Attacked) | $1,069.4M | $1,240.3M | +$170.9M |
| **Difference** | **$771.7M** | **$916.8M** | **+$145.1M** |

*Note: Treated hospitals are larger on average. The DiD design with hospital fixed effects accounts for these size differences.*

## Methodology: Difference-in-Differences

### Why DiD?
DiD compares the change in outcomes for treated hospitals (before vs. after attack) with the change for control hospitals over the same period. This removes:
- **Time-invariant differences** between hospitals (size, location, patient mix)
- **Common time shocks** affecting all hospitals (inflation, COVID-19)

### Model Specification

I estimate a two-way fixed effects (TWFE) model:

$$ \log(\text{Expense}_{it}) = \beta (\text{Treated}_i \times \text{Post}_t) + \alpha_i + \gamma_t + \varepsilon_{it} $$

Where:
- $\alpha_i$ = hospital fixed effects (absorb all time-invariant heterogeneity, including baseline size differences)
- $\gamma_t$ = year fixed effects (absorb common time shocks, e.g., inflation, COVID-19)
- $\beta$ = the DiD treatment effect (causal parameter of interest)

The log transformation allows $\beta$ to be interpreted as an approximate percentage effect.

## Key Assumption: Parallel Trends

The DiD design requires that treated and control hospitals would have followed similar trends in the absence of treatment.

### Visual Check
![Parallel Trends](figures/parallel_trends.png)

*Figure 1: Average operating expenses over time. The dashed line marks the attack (2020). Pre-trends appear similar.*

### Statistical Test
I test whether trends differ in the pre-period (2017–2019):

| Term | Coefficient | p-value |
|------|------------|---------|
| Year × Treated (pre-period) | 0.104 | 0.692 |

The high p-value (0.692) indicates no statistically significant difference in pre-trends—the parallel trends assumption is supported.

## Results

### Main DiD Estimate
| Term | Coefficient | Std. Error | p-value |
|------|------------|------------|---------|
| Treatment Effect (Treated × Post) | 0.186 | 0.098 | 0.060 |

### Interpretation
Since the outcome is in logs:
- **e^(0.186) - 1 = 0.204** → **20.4% increase**

For the average treated hospital (baseline ~$1.07B), this represents approximately **$218 million** in additional operating expenses in 2020.

### Visual Summary
![DiD Visualization](figures/did_visualization.png)

*Figure 2: Before-and-after comparison for both groups. The gap widens for treated hospitals after the attack.*

## What This Means
The analysis suggests that the Blackbaud cyberattack led to:
- A 20% increase in operating expenses for affected hospitals
- An effect that is statistically significant at the 10% level
- An economically meaningful impact (~$218M for the average affected hospital)

## Tools
- **Software:** R
- **Packages:** tidyverse, fixest, broom
- **Key functions:** feols() for fixed effects estimation

## Replication
```r
install.packages(c("tidyverse", "fixest", "broom"))
source("code/analysis.R")





