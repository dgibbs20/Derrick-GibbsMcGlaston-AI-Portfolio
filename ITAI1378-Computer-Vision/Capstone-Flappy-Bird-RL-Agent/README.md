# Capstone: Flappy Bird Reinforcement Learning Agent

## Problem
Can an AI agent learn to play a video game using only what it sees on screen, the same way a person does?

## Approach
- Simulated Flappy Bird with the **PyGame Learning Environment (PLE)**.
- Turned each game frame into an **84 × 84 grayscale image**, normalized it, and fed it to the agent.
- Trained with **Deep Q-Learning**, using experience replay and epsilon-greedy exploration.
- Started with a pretrained **MobileNetV2**, but it was far too slow (32 episodes in 12 hours), so I replaced it with a lightweight **custom CNN** that trained much faster.
- Saved model checkpoints every 5 episodes so progress survived Colab disconnects.

## Results
Training ran for 20 episodes within the time and compute limits of free Colab. The reward stayed at **−5.00**, which means the bird was still crashing almost immediately. The pipeline works end to end (environment → preprocessing → Q-network → training → saved checkpoints → test run), but the agent needed far more training episodes to learn the game.

## What I learned
- How reinforcement learning ties together an environment, a reward signal and a neural network.
- Why model size matters: swapping a heavy pretrained network for a small custom CNN made training practical.
- How to work around real constraints, like Colab resets, by restructuring code so the whole setup can rerun instantly, and fixing a model-loading error with `compile=False`.
- That an honest result, a working pipeline without a trained player yet, is still a result worth reporting.

## How to run
Open `flappy_bird_agent(1).ipynb` in Google Colab and run the cells in order. The first cell installs PLE from GitHub.

**Requirements:** `tensorflow`, `numpy`, `opencv-python`, `tqdm`, and PLE (`git clone https://github.com/ntasfi/PyGame-Learning-Environment.git` then `pip install -e .`).

**Data:** none needed. The agent learns from frames the game generates as it plays.

## Files
| File | Description |
|---|---|
| `flappy_bird_agent(1).ipynb` | Training and testing code |
| `CP_Derrick_K_GibbsMcGlaston_ITAI1378.docx` | Capstone report |
| `Flappy Bird Capstone Presentation Script.docx` | Presentation script |

The capstone slide deck (22 MB) is in my [original course repository](https://github.com/dgibbs20/jupyter-exploration/tree/main/Capstone_Project_FlappyBird).
