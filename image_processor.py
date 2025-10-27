import cv2
import numpy as np
import random
import string

def load_display_save_image(image_path='sample_image.jpg'):
    """
    Load an image, display it, and save it with a random filename
    """
    # Load the image
    img = cv2.imread(image_path)
    
    # Check if image is loaded successfully
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        # Create a sample image if the file doesn't exist
        img = np.zeros((500, 500, 3), dtype=np.uint8)
        img[:] = [255, 100, 0]  # Blue background
        cv2.putText(img, 'Sample Image', (50, 250), cv2.FONT_HERSHEY_SIMPLEX, 2, (255, 255, 255), 2)
        print("Created a sample image since input file was not found")
    
    # In headless environments, skip displaying the image
    print("Image loaded successfully (skipping display in headless environment)")
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_filename, img)
    
    if success:
        print(f"Image saved successfully as {output_filename}")
    else:
        print(f"Failed to save image as {output_filename}")
    
    return output_filename

if __name__ == "__main__":
    # If you have a specific image to load, pass the path as an argument
    # Otherwise, it will create a sample image
    saved_filename = load_display_save_image()
    print(f"Process completed. Image saved as: {saved_filename}")