import cv2
import numpy as np

def load_and_display_image(image_path):
    # Load an image from file
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Successfully loaded image with dimensions: {img.shape}")
    
    # In a headless environment, we can't display the image with cv2.imshow
    # So we'll just save it again with a different name to demonstrate the functionality
    output_path = "processed_" + image_path
    cv2.imwrite(output_path, img)
    print(f"Processed image saved as: {output_path}")

def main():
    # You can load any image file here
    image_path = "1rb38ncwkn.jpg"  # Using the randomly named image we created
    load_and_display_image(image_path)

if __name__ == "__main__":
    main()
