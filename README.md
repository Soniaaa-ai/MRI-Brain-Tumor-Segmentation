# MRI Brain Tumor Segmentation

Implementation of the paper:

> **"A Comparison of Tumor Detection Approaches Based on K-means+GA, Watershed Clustering, and Otsu Threshold Method"**  
> Sonia Rezaei — *Asian Pacific Journal of Cancer Nursing*, pp. 97–103  
> DOI: 10.31557/APJCN.1857.20250911

---

## Files

| File | Description |
|------|-------------|
| `ROI_Selection.m` | Draw ground truth mask manually on each MRI image |
| `Kmeans_GA.m` | Tumor detection using K-means + Genetic Algorithm |
| `Otso_clustering.m` | Tumor detection using Otsu thresholding |
| `Watershed01.m` | Watershed segmentation on image 1 (11.png) |
| `Watershed02.m` | Watershed segmentation on image 2 (77.png) |
| `Watershed03.m` | Watershed segmentation on image 3 (161.png) |

---

## MRI Images Used

| File | Description |
|------|-------------|
| `11.png` | MRI Image 1 |
| `77.png` | MRI Image 2 |
| `161.png` | MRI Image 3 |

---

## How to Run

### Step 1 — Create ground truth masks
Run `ROI_Selection.m` first.  
It opens each image and lets you draw the tumor region manually.  
Saves: `bw1.mat`, `bw3.mat`, `bw4.mat`

### Step 2 — Run the segmentation methods

```matlab
% Method 1: K-means + Genetic Algorithm
run('Kmenas_GA.m')

% Method 2: Otsu Thresholding
run('Otso_clustering.m')

% Method 3: Watershed Segmentation
run('Watershed01.m')   % Image 1
run('Watershed02.m')   % Image 2
run('Watershed03.m')   % Image 3
```

Each script shows the segmentation result and a **confusion matrix** at the end.

---

## Requirements

- MATLAB R2019b or later
- Image Processing Toolbox
- Global Optimization Toolbox (for K-means+GA)

---

## Results Summary (from paper)

| Method | Image 1 Error | Image 2 Error | Image 3 Error |
|--------|:---:|:---:|:---:|
| K-means + GA | ~6% | ~1.3% | ~2.4% |
| Otsu | ~6% | ~1.3% | ~2.4% |
| Watershed | ~9% | ~2.3% | ~3.7% |

---

## Citation

```bibtex
@article{rezaei2025tumor,
  title   = {A Comparison of Tumor Detection Approaches Based on
             K-means+GA, Watershed Clustering, and Otsu Threshold Method},
  author  = {Rezaei, Sonia},
  journal = {Asian Pacific Journal of Cancer Nursing},
  pages   = {97--103},
  year    = {2025},
  doi     = {10.31557/APJCN.1857.20250911}
}
```
