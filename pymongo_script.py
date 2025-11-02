import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/access database
        db = client["sample_db"]
        
        # Create/access collection
        collection = db["sample_collection"]
        
        # Sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": datetime.utcnow()
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    inserted_id = insert_document()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write('# Generated PyMongo script\n')
        f.write('# This script inserts a document into MongoDB\n\n')
        f.write('import pymongo\n')
        f.write('import random\n')
        f.write('import string\n')
        f.write('from datetime import datetime\n\n')
        f.write('def generate_random_filename():\n')
        f.write('    """Generate a random filename with .py extension"""\n')
        f.write('    random_name = \'\'.join(random.choices(string.ascii_lowercase + string.digits, k=10))\n')
        f.write('    return f"{random_name}.py"\n\n')
        f.write('def insert_document():\n')
        f.write('    """Connect to MongoDB and insert a sample document"""\n')
        f.write('    try:\n')
        f.write('        # Connect to MongoDB (assumes MongoDB is running locally)\n')
        f.write('        client = pymongo.MongoClient("mongodb://localhost:27017/")\n\n')
        f.write('        # Create/access database\n')
        f.write('        db = client["sample_db"]\n\n')
        f.write('        # Create/access collection\n')
        f.write('        collection = db["sample_collection"]\n\n')
        f.write('        # Sample document to insert\n')
        f.write('        sample_document = {\n')
        f.write('            "name": "John Doe",\n')
        f.write('            "email": "john.doe@example.com",\n')
        f.write('            "age": 30,\n')
        f.write('            "city": "New York",\n')
        f.write('            "timestamp": datetime.utcnow()\n')
        f.write('        }\n\n')
        f.write('        # Insert the document\n')
        f.write('        result = collection.insert_one(sample_document)\n\n')
        f.write('        print(f"Document inserted with ID: {result.inserted_id}")\n\n')
        f.write('        # Close the connection\n')
        f.write('        client.close()\n\n')
        f.write('        return result.inserted_id\n\n')
        f.write('    except pymongo.errors.ConnectionFailure:\n')
        f.write('        print("Could not connect to MongoDB. Please ensure MongoDB is running.")\n')
        f.write('        return None\n')
        f.write('    except Exception as e:\n')
        f.write('        print(f"An error occurred: {e}")\n')
        f.write('        return None\n\n')
        f.write('if __name__ == "__main__":\n')
        f.write('    inserted_id = insert_document()\n')
        
    print(f"Script saved to randomly named file: {random_filename}")