import json
import random
import string
import os


def save_user_data(user_dict, output_dir="."):
    """
    Manipulates a user data dictionary and saves it to a file with a random name.
    
    Args:
        user_dict (dict): Dictionary containing user data
        output_dir (str): Directory where the file should be saved (default is current directory)
    
    Returns:
        str: The full path of the saved file
    """
    # Validate input
    if not isinstance(user_dict, dict):
        raise TypeError("user_dict must be a dictionary")
    
    # Manipulate the dictionary - add timestamp and random ID if not present
    import datetime
    if 'created_at' not in user_dict:
        user_dict['created_at'] = datetime.datetime.now().isoformat()
    
    if 'user_id' not in user_dict:
        user_dict['user_id'] = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12)) + '.json'
    file_path = os.path.join(output_dir, random_name)
    
    # Save the dictionary to the file
    with open(file_path, 'w', encoding='utf-8') as f:
        json.dump(user_dict, f, ensure_ascii=False, indent=2)
    
    print(f"User data saved to: {file_path}")
    return file_path


def load_user_data(file_path):
    """
    Loads user data from a JSON file.
    
    Args:
        file_path (str): Path to the JSON file
    
    Returns:
        dict: The loaded user data
    """
    with open(file_path, 'r', encoding='utf-8') as f:
        return json.load(f)


# Example usage
if __name__ == "__main__":
    # Create sample user data
    user_data = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York"
    }
    
    # Save the user data to a file with random name
    saved_file = save_user_data(user_data)
    
    # Load and display the saved data
    loaded_data = load_user_data(saved_file)
    print("Loaded data:", loaded_data)