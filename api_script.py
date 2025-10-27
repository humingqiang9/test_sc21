#!/usr/bin/env python3
"""
Python script to call a REST API using the requests library.
This script demonstrates making a GET request to a public API and handling the response.
"""

import requests
import json
import random
import string

def make_api_call():
    """Make a GET request to a public REST API and return the response."""
    # Using JSONPlaceholder as a demo API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        print(f"Status Code: {response.status_code}")
        print(f"Response Headers: {dict(response.headers)}")
        print(f"Response JSON: {json.dumps(response.json(), indent=2)}")
        
        return response.json()
    
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    print("Making API call...")
    api_data = make_api_call()
    
    if api_data:
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"Saving script to randomly named file: {random_filename}")
        
        # Save this script to the randomly named file
        with open(random_filename, 'w') as f:
            f.write('''#!/usr/bin/env python3
"""
Python script to call a REST API using the requests library.
This script demonstrates making a GET request to a public API and handling the response.
"""

import requests
import json
import random
import string

def make_api_call():
    """Make a GET request to a public REST API and return the response."""
    # Using JSONPlaceholder as a demo API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        print(f"Status Code: {response.status_code}")
        print(f"Response Headers: {dict(response.headers)}")
        print(f"Response JSON: {json.dumps(response.json(), indent=2)}")
        
        return response.json()
    
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    print("Making API call...")
    api_data = make_api_call()
    
    if api_data:
        print("API call completed successfully!")
''')
        
        print(f"Script saved as {random_filename}")