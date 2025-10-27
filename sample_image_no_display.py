import cv2
import numpy as np
import random
import string
import os

def create_sample_image():
    """Create a sample image with some basic shapes and text"""
    # Create a white background image
    img = np.ones((400, 600, 3), dtype=np.uint8) * 255
    
    # Draw a rectangle
    cv2.rectangle(img, (50, 50), (200, 150), (0, 255, 0), -1)  # Green filled rectangle
    
    # Draw a circle
    cv2.circle(img, (300, 100), 50, (255, 0, 0), -1)  # Blue circle
    
    # Draw a line
    cv2.line(img, (100, 200), (500, 200), (0, 0, 255), 5)  # Red line
    
    # Add text
    cv2.putText(img, 'Sample Image', (100, 300), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)
    
    return img

def main():
    # Create a sample image
    img = create_sample_image()
    
    # Save the original image to a file with a random name
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    cv2.imwrite(random_name, img)
    print(f"Image saved as: {random_name}")
    
    # Now create the Python script with OpenCV code and save it with a random name
    script_content = f'''import cv2
import numpy as np

def load_and_display_image(image_path):
    # Load an image from file
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {{image_path}}")
        return
    
    print(f"Successfully loaded image with dimensions: {{img.shape}}")
    
    # In a headless environment, we can't display the image with cv2.imshow
    # So we'll just save it again with a different name to demonstrate the functionality
    output_path = "processed_" + image_path
    cv2.imwrite(output_path, img)
    print(f"Processed image saved as: {{output_path}}")

def main():
    # You can load any image file here
    image_path = "{random_name}"  # Using the randomly named image we created
    load_and_display_image(image_path)

if __name__ == "__main__":
    main()
'''
    
    # Generate a random name for the Python script
    random_script_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12)) + '.py'
    
    # Write the script content to the randomly named file
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved as: {random_script_name}")

if __name__ == "__main__":
    main()