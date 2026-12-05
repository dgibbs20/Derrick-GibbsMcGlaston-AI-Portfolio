# Derrick K. Gibbs-McGlaston — Applied AI Portfolio

**Bachelor of Applied Technology (B.A.T.) in Artificial Intelligence and Robotics** · Houston City College
Founder, GMX Quantum LLC

I build AI systems that people can trust: tools that explain their reasoning, show their sources, and say plainly what they can't do. This portfolio collects my work across the Applied AI and Robotics program, from computer vision and machine learning foundations to deep learning, data science, and AI agents.

**Contact:** [LinkedIn](https://www.linkedin.com/in/derrick-k-gibbs-mcglaston-61b9333b0/) · [GitHub (dgibbs20)](https://github.com/dgibbs20) · [GMX Quantum](https://gmxquantum.com) · [derrick@gibbsmcglaston.com](mailto:derrick@gibbsmcglaston.com)

---

## Featured projects

| Project | Course | What it does | Key technologies |
|---|---|---|---|
| [**Budget Buddy**](ITAI2377-Data-Science-for-AI-and-Robotics/Final-Project-Budget-Buddy/) | ITAI 2377 | A retrieval-based assistant that answers first-time budgeters' questions with real, cited CFPB guidance, refuses out-of-scope questions, and does budget math in code. Found the right article in the top 5 for 96.6% of test questions, against 71.4% for a keyword baseline. | Python, web crawling, TF-IDF, sentence embeddings (MiniLM), FAISS, scikit-learn |
| [**CodeCoach**](ITAI2376-Deep-Learning/06_Capstone_AI_Agent_CodeCoach/) | ITAI 2376 | An AI tutor agent for beginner Python that runs learner code safely, retrieves lessons, and uses reinforcement learning to pick the right difficulty. 37/37 automated tests pass. | Python, agent design (plan, act, reflect), multi-armed bandit RL, TF-IDF retrieval, sandboxed code execution |
| [**Smart Budgeting Agent**](ITAI2277-AI-Programming-Capstone/Smart-Budgeting-Agent/) | ITAI 2277 | A full-stack app that categorizes spending transactions with a machine learning model behind a FastAPI backend, a SQLite database, and a JavaScript front end. | Python, FastAPI, scikit-learn, SQLite, HTML/CSS/JavaScript |

---

## Courses

| Course | Description | Highlights |
|---|---|---|
| [**ITAI 1378** Computer Vision for AI](ITAI1378-Computer-Vision/) | Image processing, classical ML for images, neural networks and object detection | Flappy Bird reinforcement learning agent (Deep Q-Learning on raw pixels); cat-vs-dog detector with MobileNetV2 transfer learning |
| [**ITAI 2277** AI Programming Capstone](ITAI2277-AI-Programming-Capstone/) | Building and shipping a complete AI application | Smart Budgeting Agent (full-stack ML app) |
| [**ITAI 2372** Artificial Intelligence Applications](ITAI2372-AI-Applications/) | How AI is applied across industries, and its risks | Danske Bank fraud-detection case study, financial news sentiment tracker, smart-cities analysis |
| [**ITAI 1371** Introduction to Machine Learning](ITAI1371-Intro-to-Machine-Learning/) | Core supervised and unsupervised learning (team labs) | Stroke-prediction data preparation (midterm), ensembles, K-Means and PCA |
| [**ITSE 1346** Database Theory and Design](ITSE1346-Database-Theory-and-Design/) | Relational design, normalization and SQL | Academic database schema and SQL query projects |
| [**ITAI 2376** Deep Learning](ITAI2376-Deep-Learning/) | Neural network frameworks, architectures, training, generative models, NLP, agents | Diffusion model on MNIST, TensorFlow vs. PyTorch study, CodeCoach agent |
| [**ITAI 2377** Data Science for AI and Robotics](ITAI2377-Data-Science-for-AI-and-Robotics/) | Data collection, preprocessing, pipelines and evaluation for AI | Budget Buddy final project, enterprise and cloud data-pipeline labs |

---

## Skills and technologies

- **Languages and data:** Python, SQL, pandas, NumPy, JavaScript, HTML/CSS
- **Machine learning:** scikit-learn (regression, classification, ensembles, clustering, PCA), model evaluation (cross-validation, Recall@k, MRR, confusion matrices)
- **Deep learning:** TensorFlow/Keras, PyTorch, CNNs, transfer learning (MobileNetV2), U-Net diffusion models, Transformers (concepts)
- **AI systems:** retrieval-augmented assistants, sentence embeddings, FAISS vector search, AI agents with tools, memory and safety checks, reinforcement learning (Deep Q-Learning, bandits)
- **Data engineering:** web crawling with robots.txt compliance, preprocessing pipelines, SQLite, data-quality auditing
- **Deployment:** FastAPI, Google Colab, Git and GitHub
- **Professional:** technical writing, honest evaluation and limitation reporting, presenting to technical and non-technical audiences, team collaboration

## How this repository is organized

Each course has its own folder with a README. Each project folder has its own README covering the **problem, approach, results, what I learned, how to run it, and where the data comes from**, plus the actual code (`.py` or `.ipynb`). Notebooks open on GitHub or in Google Colab (**File > Open notebook > GitHub**).

The presentation for this portfolio is in [Presentation/](Presentation/).

## Attribution

Course assignments, lab templates and datasets belong to their original authors and are credited in each project's README. Team projects are labeled as team work, with my own contribution noted.
