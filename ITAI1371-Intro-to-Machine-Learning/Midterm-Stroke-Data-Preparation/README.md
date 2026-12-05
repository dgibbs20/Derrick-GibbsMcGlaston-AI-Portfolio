# Midterm: Stroke Dataset Preparation (team project, BetaThetas)

## Problem
Prepare a medical dataset for a stroke-prediction model so that the final evaluation is honest, with no information leaking from the test set into training.

## Approach
- **Split first:** the original dataset is never changed. It's split 70% training / 30% testing before anything else happens.
- All exploration, cleaning, encoding, scaling and class balancing happen **only on the training portion**. The test set stays untouched for the final project.
- Stroke cases are rare, so the training data is balanced to keep the model from ignoring the minority class.

## Results
The notebook produces a clean training set, a balanced training set, and an untouched test set, ready for modeling. See the notebook outputs and the proposal for details.

## What I learned
Why the order of operations matters: preprocessing before splitting quietly leaks test information and makes results look better than they are. My personal reflection is in `Midterm_Reflection_Derrick_GibbsMcGlaston_ITAI1371.pdf`.

## How to run
Open `L_Midterm_BetaThetas_ITAI1371.ipynb` in Google Colab and run all cells. It asks you to upload `dataset.csv`.

**Requirements:** `pandas`, `numpy`, `matplotlib`, `scikit-learn`

**Data:** the stroke dataset is documented in `Midterm_Dataset_Source_BetaThetas_ITAI1371.pdf`. The data files are not stored here, so download the dataset from that source and upload it as `dataset.csv` when the notebook asks.

## Files
| File | Description |
|---|---|
| `L_Midterm_BetaThetas_ITAI1371.ipynb` | Data preparation notebook |
| `Midterm_Proposal_BetaThetas_ITAI1371.pdf` | Team proposal |
| `Midterm_Dataset_Source_BetaThetas_ITAI1371.pdf` | Dataset source and description |
| `Midterm_Reflection_Derrick_GibbsMcGlaston_ITAI1371.pdf` | My individual reflection |
