import os
import random
import string
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.vba"

def copy_vba_with_random_name():
    """Copy the original VBA file with a random name"""
    original_file = "format_excel_macro.bas"
    random_filename = generate_random_vba_filename()
    
    # Copy the file with the new random name
    shutil.copy(original_file, random_filename)
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    random_file = copy_vba_with_random_name()