# CodeCoach: An Adaptive Python Learning Companion Agent

**ITAI 2376 Capstone Project, Option 4: Interactive Learning Companion**
**Group:** Solo project
**Participant:** Derrick Gibbs-McGlaston

CodeCoach is an AI agent that teaches beginner Python. It keeps a profile of the learner, chooses the next topic and difficulty level, checks the learner's code by running it against test cases, gives hints and short lessons, and improves how it chooses difficulty by learning from rewards and learner feedback.

## Files

| File | What it is |
|---|---|
| `CodeCoach.ipynb` | The complete agent, demo session, test suite and RL evaluation (Google Colab notebook, saved with outputs) |
| `requirements.txt` | Python packages the notebook uses |
| `figures/figure1_reward_curves.png`, `figures/figure2_learned_q_values.png` | Charts produced by Section 10 of the notebook |
| `FN_Report_DerrickGibbsMcGlaston_Solo_ITAI2376.pdf` | The 7-page project report |
| `README.md` | This file |

## Results at a glance

- **37 / 37** automated tests pass (tools, error handling, safety, memory, reward math).
- Against simulated beginner, intermediate and advanced learners, the adaptive policy learned the right difficulty level for all three and beat random difficulty for every learner.
- The demo video was submitted through Canvas. At about 400 MB, it's too large for GitHub's 25 MB web upload limit.

## Setup (Google Colab)

1. Go to https://colab.research.google.com and choose **File > Upload notebook**, then pick `CodeCoach.ipynb`.
2. Choose **Runtime > Run all**. The first cell installs the only extra package (`openai`); scikit-learn, NumPy and matplotlib already come with Colab.
3. A full run takes about one to two minutes on the free CPU runtime. No GPU is needed.

**Optional LLM helper.** The agent runs fully without any API key. To turn on the optional LLM explanations, open the key icon (Secrets) in Colab's left sidebar, add a secret named `OPENAI_API_KEY`, and allow notebook access. If the key is missing or a call fails, the agent automatically falls back to its own lesson notes and says which source it used. No keys or secrets are stored in this repository.

**Running locally instead.** Install Python 3.10 or newer, run `pip install -r requirements.txt jupyter`, then `jupyter notebook CodeCoach.ipynb`. Remove the `!pip install` line in the first code cell if you are not in Colab.

## Chatting with the agent

Section 11 has an interactive chat. Set `RUN_INTERACTIVE = True` and run that cell. Try:

- `give me an exercise` or `give me a lists exercise`
- `hint`, `skip`, `progress`, `explain how for loops work`
- `feedback: too easy`, `feedback: too hard`, `feedback: just right`
- To submit multi-line code, type `submit:` on its own line, paste the function, then type `end`.
- Type `quit` to stop. Progress is saved to `learner_profile.json`.

## How the notebook is organized

1. Setup and configuration
2. Safety and security layer (`SafetyGuard`)
3. Tools: code execution (`CodeRunnerTool`), TF-IDF knowledge retrieval (`KnowledgeRetrieverTool`), optional LLM helper (`LLMHelperTool`)
4. Memory system (`LearnerMemory`, saved as JSON)
5. Input processing (`InputProcessor`)
6. Reinforcement learning: reward function and epsilon-greedy bandit policy (`DifficultyPolicy`)
7. The agent: Planning-then-Execution with Reflection and a ReAct-style reasoning trace (`CodeCoachAgent`)
8. Demonstration session
9. Evaluation A: automated test suite (37 tests)
10. Evaluation B: adaptive policy vs. fixed and random difficulty on simulated learners
11. Interactive chat
12. Limitations
