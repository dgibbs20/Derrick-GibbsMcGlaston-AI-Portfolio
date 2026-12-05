# Midterm: Object Detection Model Enhancement (SSD MobileNetV2)

## Problem
Build an object detector that works well within the limits of free-tier Google Colab.

## Approach
- **Data:** the Oxford-IIIT Pet Dataset (loaded through TensorFlow Datasets), simplified to a cat-vs-dog task, with the labeled head bounding box as the detection target.
- **Preprocessing:** images resized to 224 × 224 and normalized to [0, 1] in a `tf.data` pipeline with batching and prefetching.
- **Model:** **MobileNetV2** pretrained on ImageNet as a frozen feature extractor, with two heads: one predicts the four bounding-box coordinates and one classifies cat or dog.
- Trained for 5 epochs and saved in HDF5 (`.h5`) format.

## Results
- Training classification accuracy: **99.8%**; validation accuracy: **99.18%**
- Bounding-box loss: **0.0230** (training), about **0.2226** (validation)

The gap between training and validation box loss shows the localization head has more room to improve than the classifier.

## What I learned
Transfer learning, dual-output models, bounding-box formatting and efficient `tf.data` pipelines. With more compute, I'd fine-tune the deeper backbone layers, add data augmentation, and compare against EfficientDet Lite or TinyYOLO.

## How to run
Open `MT_DerrickGibbsMcGlaston_ITAI_1378.ipynb` in Google Colab and run all cells.

**Requirements:** `tensorflow`, `tensorflow-datasets`, `numpy`, `matplotlib`

**Data:** the Oxford-IIIT Pet Dataset downloads automatically through `tensorflow_datasets` (`oxford_iiit_pet`).

## Files
| File | Description |
|---|---|
| `MT_DerrickGibbsMcGlaston_ITAI_1378.ipynb` | Notebook with code and outputs |
| `MT_DerrickGibbsMcGlaston_ITAI_1378_Report.pdf` | Written report |
