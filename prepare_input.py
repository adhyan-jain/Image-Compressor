from PIL import Image
import numpy as np

# Convert image to grayscale text file for Verilog compression

input_path = r"C:\Users\Adhyan\OneDrive\Desktop\image_compressor\input.jpg"
output_gray = r"C:\Users\Adhyan\OneDrive\Desktop\image_compressor\input_pixels.txt"
output_gray_img = r"C:\Users\Adhyan\OneDrive\Desktop\image_compressor\input_grayscale.png"

print("Loading image...")
img = Image.open(input_path).convert('L')  # Convert to grayscale
width, height = img.size
pixels = np.array(img).flatten()

print(f"Image: {width} x {height} = {width*height} pixels")

# Save grayscale image for comparison
img.save(output_gray_img)
print(f"✓ Grayscale image: {output_gray_img}")

# Save grayscale data to text file
print("Saving pixel data...")
with open(output_gray, 'w') as f:
    for val in pixels:
        f.write(f"{val:02X}\n")

print(f"✓ Pixel data: {output_gray}")
print(f"\nReady for Verilog compression (2:1 ratio)")
print(f"Next: Run compress_mask.v or compress_mux.v in ModelSim")
