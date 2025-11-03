from PIL import Image
import numpy as np

# Reconstruct grayscale images from compressed data and create comparisons

original_img = Image.open(r"C:\Users\Adhyan\OneDrive\Desktop\image_compressor\input_grayscale.png")
width, height = original_img.size
total_pixels = width * height

print(f"Original: {width}x{height} = {total_pixels} pixels")

def reconstruct_grayscale(compressed_file, output_path):
    # Read compressed values
    compressed = [int(line.strip(), 16) for line in open(compressed_file) if line.strip()]
    print(f"  Read {len(compressed)} compressed values")
    
    # Expand: Each compressed pixel becomes 2 pixels
    pixels = []
    for val in compressed:
        pixels.extend([val, val])
    
    # Trim or pad to exact size
    pixels = pixels[:total_pixels]
    if len(pixels) < total_pixels:
        pixels.extend([pixels[-1]] * (total_pixels - len(pixels)))
    
    # Create grayscale image
    img_array = np.array(pixels, dtype=np.uint8).reshape((height, width))
    img = Image.fromarray(img_array, mode='L')
    img.save(output_path)
    print(f"  Saved: {output_path}")
    return img

def create_comparison(original, compressed, output_path):
    comparison = Image.new('L', (width * 2, height))
    comparison.paste(original, (0, 0))
    comparison.paste(compressed, (width, 0))
    comparison.save(output_path)
    print(f"  Comparison: {output_path}")

print("\nMASK Method:")
try:
    mask_img = reconstruct_grayscale(
        r"C:\Users\Adhyan\OneDrive\Desktop\image_compressor\compressed_mask.txt",
        r"C:\Users\Adhyan\OneDrive\Desktop\image_compressor\mask_reconstructed.png"
    )
    create_comparison(original_img, mask_img,
        r"C:\Users\Adhyan\OneDrive\Desktop\image_compressor\comparison_mask.png")
except Exception as e:
    print(f"  Error: {e}")

print("\nMUX Method:")
try:
    mux_img = reconstruct_grayscale(
        r"C:\Users\Adhyan\OneDrive\Desktop\image_compressor\compressed_mux.txt",
        r"C:\Users\Adhyan\OneDrive\Desktop\image_compressor\mux_reconstructed.png"
    )
    create_comparison(original_img, mux_img,
        r"C:\Users\Adhyan\OneDrive\Desktop\image_compressor\comparison_mux.png")
except Exception as e:
    print(f"  Error: {e}")

print("\nDone! Open comparison_mask.png and comparison_mux.png")
