# A02: A Comparative Analysis of Machine Learning and Deep Learning Tools and Frameworks

**Topic:** TensorFlow vs. PyTorch

## What I did
I compared the two most widely used deep learning frameworks on their background, ease of use, deployment tools, scalability and real-world use. Then I built a small neural network in Google Colab with each framework and trained both on the same 500 computer-generated examples with two input features (binary classification).

## What I found
- TensorFlow reached **95.40%** training accuracy and PyTorch reached **99.40%**.
- That gap does **not** prove PyTorch is better. The two models used different training settings, and accuracy was measured on the training data rather than on new test data. A fair comparison would need matched settings, a held-out test set, and repeated runs.
- My conclusion: the best framework depends on the job. TensorFlow and Keras are strong for an integrated build-to-deploy workflow, and PyTorch is strong for flexible, Python-first experimentation.

## Files
| File | Description |
|---|---|
| `A02a_Solo_DerrickKGibbsMcGlaston_ITA2376.pptx` | 15-slide presentation |
| `A02a_Solo_DerrickKGibbsMcGlaston_ITA2376.ipynb` | Colab notebook that trains the TensorFlow and PyTorch models |
| `A02a_Solo_DerrickKGibbsMcGlaston_ITA2376.ipynb.pdf` | PDF of the executed notebook |
| `A02b_Solo_DerrickKGibbsMcGlaston_ITA2376.docx` | Written summary |

## Sources
- TensorFlow. Keras guide. https://www.tensorflow.org/guide/keras
- TensorFlow. Case studies. https://www.tensorflow.org/about/case-studies
- Keras. Serving TensorFlow models with TF Serving. https://keras.io/examples/keras_recipes/tf_serving/
- PyTorch. PyTorch 2.x. https://pytorch.org/get-started/pytorch-2-x/
- PyTorch. torch.compiler documentation. https://docs.pytorch.org/docs/stable/torch.compiler.html
- PyTorch. Case studies. https://pytorch.org/case-studies/
