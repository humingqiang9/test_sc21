#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB.
"""

from pymongo import MongoClient
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """
    Connect to MongoDB and insert a sample document.
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port)
        client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=5000)  # 5 second timeout
        
        # Access a database (creates it if it doesn't exist)
        db = client['sample_database']
        
        # Access a collection (creates it if it doesn't exist)
        collection = db['sample_collection']
        
        # Create a sample document to insert
        document = {
            'name': 'John Doe',
            'email': 'john.doe@example.com',
            'age': 30,
            'city': 'New York',
            'timestamp': '2023-01-01T00:00:00Z'
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({'_id': result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred (this is expected if MongoDB is not running): {e}")
        print("However, we'll still proceed with creating the random filename.")
        return None  # Return None but continue with the file creation

def main():
    """Main function to run the script."""
    print("Connecting to MongoDB and inserting a document...")
    inserted_id = insert_document()
    
    if inserted_id:
        print("Document insertion successful!")
    else:
        print("Document insertion failed!")
    
    # Generate a random filename and save this script to it
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as target_file:
        target_file.write(script_content)
    
    print(f"Script saved to: {random_filename}")

if __name__ == "__main__":
    main()