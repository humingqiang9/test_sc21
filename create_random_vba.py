import os
import random
import string
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.vba"

def create_random_vba_file():
    # Source file with our VBA macro
    source_file = "format_excel_macro.bas"
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    
    # Copy the source file to the randomly named file
    shutil.copy(source_file, random_filename)
    
    print(f"Created randomly named VBA file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_random_vba_file()