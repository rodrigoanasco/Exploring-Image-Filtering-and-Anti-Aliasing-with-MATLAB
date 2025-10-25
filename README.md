# 🧠 CMPT 361 – Assignment 1  
**Frequency-Domain Filtering and Edge Detection in Digital Images**  
*Author: Rodrigo Anasco — Student No: 301573053*

---

## 📘 Overview
This MATLAB project explores the relationship between **spatial and frequency-domain filtering**, **anti-aliasing**, and **edge detection**.  
Two images—one smooth and one detailed—are processed through a series of filters and transformations to analyze how frequency content changes under various operations.

The project also includes an **HTML report** (`CMPT 361 HW1 - Rodrigo Anasco.html`) that presents and discusses the visual results produced by the MATLAB script.

---

## 📂 Project Structure
```
Assignment1_Code/
│
├── Assignment1.m              # Main MATLAB script (core processing pipeline)
├── chess.jpg                  # High-frequency input image (chessboard)
├── snupy.jpg                  # Low-frequency input image (dog plush)
│
└── Assignment1_report/
    ├── CMPT 361 HW1 - Rodrigo Anasco.html   # Final HTML report with images + analysis
    ├── gaus-surf.png                        # Gaussian kernel visualization
    ├── dog-surf.png                         # DoG kernel visualization
    ├── HP-... / LP-...                      # Filtered, Fourier, and edge detection results
```

---

## ⚙️ How to Run the Project

### 1️⃣ Open MATLAB
Launch MATLAB and navigate to the project root folder:

```matlab
cd('path_to_folder/Assignment1_Code')
```

### 2️⃣ Run the Script
Execute the main script:

```matlab
Assignment1
```

> 💡 This script automatically generates all intermediate images (filtered, frequency-domain, and edge detection results) and saves them in the `Assignment1_report/` folder.

### 3️⃣ View the Report
After the script finishes running:
- Open `Assignment1_report/CMPT 361 HW1 - Rodrigo Anasco.html`
- It will display all generated images and detailed explanations of each processing step.

---

## 🔬 Processing Pipeline

### **1. Image Preparation**
- Two images are loaded, converted to grayscale, cropped, and resized to 500×500.  
- Saved as:
  - `LP.png` – *Low-pass (smooth) image*  
  - `HP.png` – *High-pass (detailed) image*

### **2. Frequency Representation**
- 2D Fourier transforms are computed for both images.  
- Frequency magnitude spectra are visualized and centered using `fftshift`.

### **3. Filter Visualization**
- Gaussian and Sobel kernels are defined and combined into a **Difference of Gaussians (DoG)** filter.  
- Their surfaces are visualized and exported (`gaus-surf.png`, `dog-surf.png`).

### **4. Spatial & Frequency Filtering**
- Gaussian blur applied in the **spatial domain**.
- DoG filter applied in the **frequency domain** to enhance edges.

### **5. Anti-Aliasing & Downsampling**
- Images are downsampled by factors of 2 and 4, both with and without Gaussian pre-filtering.
- Demonstrates the effect of **aliasing** in under-sampled images.

### **6. Edge Detection**
- Canny edge detector applied with multiple threshold pairs.
- Compares performance on both low- and high-frequency images.

---

## 📈 Outputs
The following categories of images are generated and stored in `Assignment1_report/`:

| Category | Example Outputs |
|-----------|----------------|
| **Filtered images** | `HP-filt.png`, `LP-filt.png` |
| **Frequency spectra** | `HP-freq.png`, `LP-freq.png`, `HP-filt-freq.png` |
| **DoG results** | `HP-dogfilt.png`, `HP-dogfilt-freq.png` |
| **Downsampling results** | `HP-sub2.png`, `HP-sub4.png`, `HP-sub2-aa.png`, `HP-sub4-aa.png` |
| **Edge detection** | `HP-canny-optimal.png`, `LP-canny-optimal.png`, etc. |

---

## 🧩 Dependencies
This project requires MATLAB with the following toolboxes:
- **Image Processing Toolbox**
- **Signal Processing Toolbox** (optional for Fourier visualization)

---

## 🪄 Example Output Snippet
After running `Assignment1.m`, your folder `Assignment1_report` should contain over 40 generated images like:

```
HP-filt.png
HP-filt-freq.png
HP-dogfilt.png
HP-dogfilt-freq.png
HP-canny-optimal.png
LP-canny-optimal.png
...
```

Each image corresponds to a stage in the processing pipeline.

---

## 🧾 Report Summary
The HTML file `CMPT 361 HW1 - Rodrigo Anasco.html` compiles:
- All the generated images.
- Analysis on aliasing effects, filter responses, and edge thresholding.
- Explanations for how frequency content changes between transformations.

Open it in a browser to explore the results interactively.

---

## 📜 Honor Statement
> I have not cheated in any way when doing this assignment.  
> I understand that cheating harms all classmates by shifting the grade curve.  
> Any undeserved grade increase would negatively affect others’ results, and I would never do that.

---

## 🧠 Keywords
`MATLAB` • `Image Processing` • `Fourier Transform` • `Gaussian Filtering` • `DoG` • `Anti-Aliasing` • `Canny Edge Detection` • `CMPT 361`

---

Rodrigo Anasco (2025). *Frequency-Domain Filtering and Edge Detection in Digital Images*.  
Simon Fraser University, CMPT 361: Introduction to Computer Vision.