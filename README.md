# User Data Handler

This Python module provides functionality to manipulate user data dictionaries and save them to files with random names.

## Features

- Manipulates user data dictionaries by adding metadata (timestamp and random ID)
- Saves user data to JSON files with randomly generated names
- Provides functionality to load user data from JSON files
- Includes input validation

## Usage

```python
from user_data_handler import save_user_data, load_user_data

# Create a user data dictionary
user_data = {
    "name": "John Doe",
    "email": "john.doe@example.com",
    "age": 30,
    "city": "New York"
}

# Save the user data to a file with a random name
saved_file = save_user_data(user_data)

# Load the saved data
loaded_data = load_user_data(saved_file)
```

## Function Details

### `save_user_data(user_dict, output_dir=".")`

- Takes a dictionary containing user data
- Adds a timestamp (`created_at`) and random user ID (`user_id`) if not already present
- Generates a random filename (12 random lowercase letters/digits + .json extension)
- Saves the data as a JSON file
- Returns the path of the saved file

### `load_user_data(file_path)`

- Loads user data from a JSON file
- Returns the data as a dictionary