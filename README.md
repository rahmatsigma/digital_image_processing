# Basic Digital Image Processing in Octave 📸

This repository contains an implementation of fundamental digital image processing operations written in **GNU Octave** (compatible with **MATLAB**). It serves as a practical exploration of how matrices and mathematical operations can be used to manipulate digital images.

## 🛠️ Tech Stack
* **Language:** GNU Octave / MATLAB
* **Package:** `image` (for Octave users)

## ✨ Features and Operations
This script (`tugas_operasi.m`) demonstrates several core image processing techniques divided into 5 main categories:

### 1. Point Operations
* **RGB to Grayscale Conversion:** Compares Average method vs. Luminance method ($Y = 0.299R + 0.587G + 0.114B$).
* **Image Negative:** Inverts pixel intensities.
* **Brightness Adjustment:** Shifts pixel intensities (addition/subtraction) with automatic clipping.
* **Thresholding:** Converts grayscale images to binary (black & white) using different threshold values.
* **Histogram Visualization:** Displays the pixel distribution before and after brightness adjustments.

### 2. Arithmetic Operations
* **Addition:** Combines two images.
* **Subtraction:** Finds the difference between two images.
* **Scalar Multiplication:** Increases image contrast by a scalar value.

### 3. Local Filtering
* **Mean Filter (3x3):** Applies a spatial low-pass filter to reduce 'salt and pepper' noise.

### 4. Boolean Operations
* **AND, OR, NOT:** Performs logical operations on binary images, useful for image masking and Region of Interest (ROI) extraction.

### 5. Image Blending
* **Alpha Blending:** Merges two images using varying transparency weights ($\alpha = 0.3, 0.5, 0.7$).

## 🚀 How to Run
1. Ensure you have [GNU Octave](https://octave.org/) installed.
2. Install and load the image package by running the following in the Octave command window:
   ```matlab
   pkg install -forge image
   pkg load image
3. Clone this repository:

Bash
git clone [https://github.com/yourusername/your-repo-name.git](https://github.com/yourusername/your-repo-name.git)
4. Place your two test images (gambar1.jpg and gambar2.jpg) in the exact same directory as the script.
5. Run the script tugas_operasi.m via the Octave GUI or command line.
