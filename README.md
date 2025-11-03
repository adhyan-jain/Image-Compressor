# Image Compression Using Verilog

Simple image compression using Verilog HDL. Compresses grayscale images with 2:1 ratio by averaging every 2 pixels into 1.

## Quick Start

```bash
# 1. Prepare image
python prepare_input_color.py

# 2. Compress in ModelSim
vsim -do run_compression.tcl

# 3. Reconstruct and view
python reconstruction.py

# 4. Open comparison_mask.png and comparison_mux.png
```

## How It Works

- **Compression:** Average every 2 pixels → 1 pixel (2:1 ratio)
- **Decompression:** Duplicate each compressed pixel → 2 pixels
- **Result:** Slightly blurred grayscale image

## Files

- `prepare_input_color.py` - Convert to grayscale
- `compress_mask.v` - Mask compression method
- `compress_mux.v` - Mux compression method  
- `reconstruction.py` - Decompress & create comparisons

## Notes

- Grayscale only (simpler than RGB, no color artifacts)
- Works with any image size automatically
- Both methods produce identical results
- Simple beginner-friendly code
