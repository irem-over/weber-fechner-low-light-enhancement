# Weber–Fechner Low-Light Image Enhancement

A MATLAB implementation of the low-light image enhancement method proposed by Wang, Chen, and Yuan (2022). The method improves the visibility of dark areas in color images by adapting the brightness correction to both local and global illumination.

This project was developed for a Scientific Programming course. It focuses on implementing the algorithm described in the paper rather than reproducing its full experimental evaluation.

## Method

1. Convert the input image from RGB to the CIELAB color space and extract the lightness component.
2. Estimate illumination using a Gaussian filter with a 15 × 15 window and a standard deviation of 0.5.
3. Apply an adaptive logarithmic transformation based on the local, mean, and maximum lightness values.
4. Stretch the lightness range using the 0.5th and 99.5th percentiles to improve contrast.
5. Compensate for color saturation and reconstruct the enhanced RGB image.

For the grayscale stretching step, the implementation follows the textual description in Section 3.4 of the paper. The printed Equation (15) describes the reverse mapping, so the formula was adjusted accordingly.

## Requirements

- MATLAB
- Image Processing Toolbox

## Usage

Open the project folder in MATLAB and run:

```matlab
low_light_enhancement
```

Select a low-light RGB image from the file dialog. The script displays the original and enhanced images side by side.

## Reference

Wang, W., Chen, Z., & Yuan, X. (2022). Simple low-light image enhancement based on Weber–Fechner law in logarithmic space. *Signal Processing: Image Communication, 106*, 116742.

[https://doi.org/10.1016/j.image.2022.116742](https://doi.org/10.1016/j.image.2022.116742)
