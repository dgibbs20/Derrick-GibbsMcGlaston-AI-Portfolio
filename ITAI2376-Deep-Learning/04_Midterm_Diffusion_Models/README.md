# Midterm: Creating Images with Diffusion Models

## What I did
I trained a **class-conditioned U-Net diffusion model** in Google Colab (GPU) to generate 28 × 28 grayscale handwritten digits.
- **Data:** the MNIST training set of 60,000 images, split into 48,000 for training and 12,000 for validation
- **Diffusion:** 200 noise steps, trained for 10 epochs
- **Model:** a U-Net with skip connections, plus timestep and class-label embeddings, so I can request a specific digit
- **Bonus:** evaluated the generated digits against text descriptions with a pretrained CLIP model (OpenCLIP ViT-B/32)

## Results
- Training loss fell from **0.0687** (epoch 1) to **0.0342** (epoch 10). Validation loss fell from **0.0460** to **0.0336**, with a best of **0.0334** at epoch 9.
- The final model generated examples for all ten digits, and several are clearly recognizable.
- CLIP: the average similarity between each image and its intended description was **0.310**, and the intended description scored highest for **2 out of 10** images. CLIP was trained mostly on broader image-text data, so this is an evaluation exercise, not proof that only two digits looked correct.

## What I learned
Diffusion models learn to predict noise. Adding noise step by step gives the model examples at every level of difficulty, and generation reverses that process one small step at a time.

## Files
| File | Description |
|---|---|
| `MD_Notebook_DerrickGibbsMcGlaston_ITAI.ipynb` | Final executed Colab notebook |
| `MD_Notebook_DerrickGibbsMcGlaston_ITAI.ipynb.pdf` | PDF of the executed notebook |
| `MD_Report_DerrickGibbsMcGlaston_ITAI.pdf` | Midterm analysis report with figures |
| `supporting_notebooks/` | Earlier working versions. The original starter notebook wasn't available to me, so I rebuilt the notebook from the assignment description. These are the versions I worked through along the way. |

## Sources
- Ho, J., Jain, A., & Abbeel, P. (2020). *Denoising Diffusion Probabilistic Models.* NeurIPS 2020. https://arxiv.org/abs/2006.11239
- Radford, A., et al. (2021). *Learning Transferable Visual Models From Natural Language Supervision* (CLIP). https://arxiv.org/abs/2103.00020
- OpenCLIP. https://github.com/mlfoundations/open_clip
- LeCun, Y., Cortes, C., & Burges, C. *The MNIST database of handwritten digits.*
