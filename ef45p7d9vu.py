#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API
"""

import requests
import json
import random
import string

def call_rest_api(url):
    """
    Call a REST API and return the response
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print("Calling REST API...")
    data = call_rest_api(api_url)
    
    if data:
        print("API call successful!")
        print("Data received:")
        print(json.dumps(data, indent=2))
        
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"\nSaving this script to: {random_filename}")
        
        # Read the current script content
        with open(__file__, 'r') as source_file:
            script_content = source_file.read()
        
        # Write the script content to the randomly named file
        with open(random_filename, 'w') as output_file:
            output_file.write(script_content)
        
        print(f"Script successfully saved to {random_filename}")
    else:
        print("Failed to get data from API")

if __name__ == "__main__":
    main()