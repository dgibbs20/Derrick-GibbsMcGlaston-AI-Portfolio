# Smart Budgeting Agent (Featured project)

## Problem
People abandon budgets because sorting every purchase into a category is tedious. This app categorizes transactions automatically, so tracking spending takes seconds.

## Approach
- **Model:** a scikit-learn pipeline. The training script (`backend/train_pipeline.py`) builds TF-IDF features from each transaction's description and merchant, one-hot encodes the payment method, adds amount and date features, and trains a **Linear SVC**. The app ships with a trained decision-tree model (`backend/decision_tree_expenses.pkl`).
- **Backend:** a **FastAPI** service (`backend/app.py`) with endpoints to predict a category and to save and list transactions.
- **Database:** **SQLite** (`backend/schema.sql`, `backend/db.py`).
- **Frontend:** a plain HTML/CSS/JavaScript page (`frontend/`) where a user enters a transaction and sees the predicted category.

## Results
- The full system runs end to end: enter a transaction, get a predicted category, save it to the database.
- When I reran `train_pipeline.py` for this portfolio, it scored **100% accuracy** on the held-out split of the included sample data. That number needs context: the sample has only **199 transactions**, and each description names the merchant (for example "Water Utility purchase"), which makes the task easy. It shows the pipeline works, not how it would perform on messy real bank data.

## What I learned
- How the pieces of a real AI product fit together: model, API, database and user interface.
- How to package a model with `joblib` and serve it through an API.
- That a perfect score on easy data is a warning sign, not a victory. Real-world testing needs real-world data.

## How to run
```bash
pip install -r requirements.txt
cd backend
python db.py                      # create the database
python train_pipeline.py          # optional: retrain the pipeline and write metrics/
python -m uvicorn app:app --reload --host 127.0.0.1 --port 8000
```
Then open `frontend/index.html` in a browser.

**Data:** `backend/expenses_preprocessed.csv` is the included sample of 199 labeled transactions across 8 categories (Entertainment, Food, Health, Housing, Other, Shopping, Transportation, Utilities).

## Files
| Path | Description |
|---|---|
| `backend/app.py` | FastAPI routes |
| `backend/train_pipeline.py` | Training and evaluation script |
| `backend/db.py`, `backend/schema.sql`, `backend/app.db` | SQLite database setup |
| `backend/decision_tree_expenses.pkl` | Trained model used by the app |
| `backend/expenses_preprocessed.csv` | Sample data |
| `frontend/` | Web interface |
| `requirements.txt` | Pinned dependencies |
