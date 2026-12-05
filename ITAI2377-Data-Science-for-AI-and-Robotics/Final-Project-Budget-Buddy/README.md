# Budget Buddy: Your First-Budget Companion (Featured project)

## Problem
First-time budgeters have real money questions, but general chatbots can make up answers, and wrong financial guidance can cost people money. Budget Buddy answers only from trustworthy, public-domain guidance and always shows where each answer came from.

## Approach
- **Data collection:** politely crawled **706 pages** of the Consumer Financial Protection Bureau's *Ask CFPB* and *Money as You Grow* content (one request per second, after checking robots.txt). The notebook reads CFPB's public-domain notice from the live site and stops if it's missing.
- **Preprocessing:** fixed text extraction, filled missing metadata, checked for near-duplicates (none found), and split articles into **1,056 passages** of about 180 words with a 30-word overlap.
- **Retrieval:** blends TF-IDF and **MiniLM sentence embeddings** (50/50) to find the best passages, then re-ranks them with engineered features.
- **Safety:** a scope classifier refuses investing, tax, legal and account-specific questions. A confidence gate answers "no reliable answer" when the best match is weak. Budget arithmetic is done in code, never guessed.
- **Evaluation:** 441 test questions (one per article), 5-fold cross-validation grouped by article, with 95% bootstrap confidence intervals.

## Results
- **Recall@5: 0.966** and **MRR: 0.868**, beating my plan's targets of 0.80 and 0.60. The keyword-overlap baseline scored 0.714 Recall@5.
- **91.4%** of out-of-scope questions were correctly refused (target: 90%), with a **4.5%** false-refusal rate (limit: 10%).
- Budget arithmetic passed all 5 hand-computed checks.
- **Honest limits:** my engineered re-ranking features added only a tiny gain (+0.008). The assistant also answered **none** of the six casual, real-world beginner questions I held out, because it learned from formal article titles. I did not run human testers, so I can't yet claim it helps real beginners. Both limits are explained in the report.

## What I learned
How to build an AI system that is careful by design: sourced answers, refusals, and evaluation that can't fool itself. I also learned that a model can learn writing style instead of topic, and how to catch and fix that.

## How to run
1. Open `Budget_Buddy_ITAI2377.ipynb` in Google Colab and choose **Runtime > Run all**.
2. The first run crawls the CFPB pages (about 30–40 minutes, saving as it goes). To test quickly, set `MAX_PAGES = 60` in the configuration cell.

**Requirements:** `sentence-transformers`, `faiss-cpu`, `textstat` (installed by the notebook), plus `scikit-learn`, `pandas`, `numpy`, `matplotlib`, `beautifulsoup4`, `requests`, `nltk` and `ipywidgets` (preinstalled in Colab).

**Data:** downloaded by the notebook. CFPB pages from consumerfinance.gov (public domain), and real beginner questions from the [OpenFinAL Financial_Question_Answering](https://huggingface.co/datasets/OpenFinAL/Financial_Question_Answering) dataset on Hugging Face (Apache-2.0), used for questions only.

## Files
| File | Description |
|---|---|
| `Budget_Buddy_ITAI2377.ipynb` | Full implementation with outputs |
| `FN_DerrickGibbsMcGlaston_ITAI2377.pdf` | Final report |
| `MD_DerrickGibbsMcGlaston_ITAI2377.pdf` | Midterm project plan |
