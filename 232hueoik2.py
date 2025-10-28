import cv2
import numpy as np
import os
import sys

def load_display_save_image(image_path=None):
    """
    Load an image, display it, and save it with a random name
    If no image path is provided, creates a sample image
    """
    # If no image path is provided, create a sample image
    if image_path is None or not os.path.exists(image_path):
        print("No input image provided, creating a sample image...")
        # Create a sample image (300x300 with a rectangle and text)
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        # Draw a rectangle
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)
        # Draw some text
        cv2.putText(img, 'Sample Image', (70, 150), 
                   cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        image = img
        print("Sample image created.")
    else:
        # Load the image from the provided path
        image = cv2.imread(image_path)
        if image is None:
            print(f"Could not load image from {image_path}")
            return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the display window
    
    # Generate a random filename for saving
    import random
    import string
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.png'
    
    # Save the image with the random name
    success = cv2.imwrite(random_name, image)
    if success:
        print(f"Image saved as: {random_name}")
    else:
        print("Failed to save image")

if __name__ == "__main__":
    # You can pass an image path as a command line argument
    # If no argument is provided, it will create a sample image
    image_path = sys.argv[1] if len(sys.argv) > 1 else None
    load_display_save_image(image_path)