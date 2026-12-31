# Landmark localization and evaluation

## Study design

The May 2022 report describes 400 ISBI 2015 lateral cephalograms (1935 × 2400, 0.1 mm/pixel). The team selected the senior clinician's labels for 19 points per image. The split was sequential: 001–150 for training, 151–300 for validation (“Test 1”) and 301–400 for the final test (“Test 2”). A separate local collection mentioned in the report was excluded.

The team reported training from scratch on Colab with Adam, a learning rate of 0.0005, batch size 4 and mean squared error. Training included flips, 90-degree rotations, blur, contrast and brightness changes, with matching geometric transformations for the landmarks. Evaluation used resizing and normalization. The training notebook is missing, so neither the complete augmentation policy nor the checkpoint selection can be replayed.

## From pixels to measurements

The PyTorch network has four bottleneck stages with 3, 4, 6 and 3 residual blocks. Global average pooling feeds a linear layer with 2,048 inputs and 38 outputs. For each point, the service multiplies x by the source width divided by 100 and y by the source height divided by 100, then rounds to pixels. This edition uses Pillow bilinear resizing in place of OpenCV and Albumentations. It preserves RGB channel normalization but may differ numerically.

For each landmark, take the Euclidean distance between the predicted and reference locations in original pixels, then multiply by the dataset's 0.1 mm pixel spacing. Report the mean and sample standard deviation across cases. The [CSV](results/epoch80.csv) transcribes all three splits in the original report. The portable evaluator expects paired arrays of 19 pixel coordinates in that same order. The spacing assumption applies only to images with that calibration.

## Reanalysis of archived predictions

Mean radial error in mm, averaged over 19 landmarks. Lower is better.

| Saved artifact label | Train | Validation | Test | All 400 |
| --- | ---: | ---: | ---: | ---: |
| ResNet-50, 80 epochs | 9.44 | 9.86 | 10.93 | 9.97 |
| ResNet-50, 130 epochs | 6.87 | 7.60 | 8.57 | 7.57 |
| ResNet-101, 100 epochs | 8.68 | 9.26 | 10.22 | 9.28 |

For the 80-epoch run, the final test mean calculated from the archived predictions is 10.93445 mm, which rounds to **10.93 mm**. Averaging the 19 landmark means already rounded to two decimal places in the [CSV](results/epoch80.csv) gives 10.94 mm. The table above uses the unrounded means.

A later audit decoded paired reference and prediction arrays from the private artifacts, rescaled and rounded both to the source grid, and recovered all 114 rounded entries in the original table (19 points × 3 splits × 2 statistics). The report's 5.01 mm overall spread is the average of landmark-specific sample standard deviations. The all-image values include training data.

The report calls 80 epochs the best run. The file labelled 130 epochs produced lower mean errors on every split. The filenames identify these additional experiments, and no training logs establish the reason for the discrepancy. The historical evaluator selects the 130-epoch file despite an older comment. The PyTorch server references a separate 45-epoch checkpoint. The synthetic API smoke test with those weights confirms the output shape only.

The image collection, annotations, paired tensors and checkpoints remain private. The synthetic example demonstrates the computation without reproducing the clinical data. These experiments establish neither diagnostic accuracy nor clinical safety.
