# Leaf Damage & Measurement — MATLAB Image Processing

Image-processing pipeline (MATLAB + Image Processing Toolbox) that segments leaves from
photos, measures their real-world size using a reference coin for scale, and estimates
leaf damage from missing area (holes).

Two pipelines are included:

- **Single-leaf pipeline** (`TaskC`–`TaskH`, run via `TaskCH_main.m`) — segmentation,
  morphological cleanup, RGB histograms, boundary detection, Green Leaf Index (GLI),
  and mm-scale measurements for one leaf + one coin in `leaf_coin.jpg`.
- **Multi-leaf batch pipeline** (`TaskC_MultiLeaf`–`TaskH_Multileaf`, run via
  `TaskI_main.m`) — runs the same steps across a folder of images (`1.jpg`–`25.jpg`),
  detects multiple leaves per image, crops each leaf, estimates per-leaf damage %, and
  writes a combined results table.

## How it works

1. **Segmentation** — grayscale multithresholding (`multithresh`/`imquantize`) isolates
   leaf and coin regions from the background.
2. **Cleanup** — morphological closing (`imclose`) fills small gaps in each mask.
3. **Scale calibration** — the coin's known diameter (25.9 mm, a UK 2p coin) converts
   pixel measurements to millimetres via `computeMmPerPixel.m`.
4. **Measurement** — `regionprops` extracts leaf length, width, area, and perimeter;
   `buildLeafTable.m` computes a damage percentage from holes filled by `imfill`.
5. **Output** — annotated figures, cropped leaf images with damage labels, and a CSV
   summary table (`Output/Tables/LeafMetrics_AllImages.csv`) for the batch run.

## Requirements

- MATLAB (developed against a recent release)
- Image Processing Toolbox

## Usage

```matlab
% Single leaf + coin (leaf_coin.jpg)
TaskCH_main

% Batch of 25 multi-leaf images (images/1.jpg ... images/25.jpg)
TaskI_main
```

Running `TaskI_main` creates an `Output/` folder (ignored by git) containing
per-stage figures, cropped leaf PNGs, and the combined metrics table.

## Project structure

```
.
├── TaskC.m / TaskC_MultiLeaf.m         # Segmentation
├── TaskD.m / TaskD_MultiLeaf.m         # Morphological cleanup
├── TaskE.m / TaskE_MultiLeaf.m         # RGB histograms / leaf labelling
├── TaskF.m / TaskF_MultiLeaf.m         # Boundary detection
├── TaskG.m / TaskG_MultiLeaf.m         # Centroids, GLI
├── TaskH.m / TaskH_Multileaf.m         # mm-scale measurements
├── TaskCH_main.m                       # Single-leaf pipeline entry point
├── TaskI_main.m                        # Multi-leaf batch pipeline entry point
├── buildLeafTable.m                    # Per-leaf results table + damage %
├── computeMmPerPixel.m                 # Coin-based pixel-to-mm scale
├── leafDamageAndCrop.m                 # Crop leaves, annotate with damage %
├── leafTable.m, plotRGBHistogram.m,
│   saveFig.m                           # Helper functions
└── images/                             # Input photos (leaf_coin.jpg, 1.jpg–25.jpg)
```

## Notes

- In `TaskI_main.m`, `close(fig)` can be commented out to keep figure windows open,
  and the image loop can be shortened while testing.
