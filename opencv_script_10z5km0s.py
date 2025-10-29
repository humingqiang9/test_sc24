import cv2
import numpy as np
import os
import sys

def main():
    # Load an image from file
    image_path = 'sample_image.jpg'
    
    # Check if the image file exists
    if not os.path.exists(image_path):
        print(f"Error: {image_path} not found!")
        sys.exit(1)
    
    # Load the image
    image = cv2.imread(image_path)
    
    # Check if the image was loaded successfully
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        sys.exit(1)
    
    print(f"Image loaded successfully. Shape: {image.shape}")
    
    # Check if we're in a GUI environment before trying to display
    display_env = os.getenv('DISPLAY')
    if display_env:
        # Display the image in a window (only if GUI is available)
        cv2.imshow('Loaded Image', image)
        
        # Wait for a key press (0 means wait indefinitely)
        print("Press any key to close the image window...")
        cv2.waitKey(0)
        
        # Close all OpenCV windows
        cv2.destroyAllWindows()
    else:
        print("Running in headless environment, skipping image display...")
        print("Image display would work in a GUI environment.")
    
    # Save the image to a new file (demonstrating the save functionality)
    output_path = 'output_image.jpg'
    success = cv2.imwrite(output_path, image)
    
    if success:
        print(f"Image saved successfully as {output_path}")
    else:
        print(f"Failed to save image as {output_path}")

if __name__ == "__main__":
    main()