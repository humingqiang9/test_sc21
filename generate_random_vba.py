import os
import random
import string
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

def copy_macro_to_random_file():
    """Copy the original macro to a randomly named .vba file"""
    source_file = "/workspace/format_excel_macro.vba"
    
    # Check if the source file exists
    if not os.path.exists(source_file):
        print(f"Source file {source_file} does not exist!")
        return
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    random_filepath = f"/workspace/{random_filename}"
    
    # Copy the file
    shutil.copy2(source_file, random_filepath)
    
    print(f"VBA macro copied to randomly named file: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    copy_macro_to_random_file()