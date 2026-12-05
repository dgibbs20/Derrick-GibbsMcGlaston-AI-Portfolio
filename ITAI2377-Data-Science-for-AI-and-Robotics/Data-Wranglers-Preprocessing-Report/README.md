# Data Wranglers: Preprocessing a Churn Dataset

## Problem
A streaming service wants a deep learning model that predicts which customers will cancel. A model can only learn from what it is given, so the data has to be checked first.

## Approach
Audited the `customer_profiles.csv` export (400 customers, 82 of whom churned, or 20.5%) and documented each data-quality issue, why it matters, and how to fix it.

## Results
Key findings include:
- **Unreliable ages:** 70 of 400 customers (17.5%) have no usable age (blank, impossible values like 999, or words like "forty").
- **Inconsistent locations:** Texas appears in 9 different spellings, and cities are mixed in with states. 25 locations (6.3%) are blank.
- **Inconsistent plan and payment names**, which would split one category into several.

## What I learned
Preprocessing decides what a model learns. Small inconsistencies, multiplied across a million customers, turn into large, silent errors.

## Files
`Data_Wranglers_Report_DerrickGibbsMcGlaston_ITAI2377.docx` is the full report. This was a written analysis, so it has no code. The dataset was provided in class. The presentation and video (about 145 MB each) are too large for this repository.
