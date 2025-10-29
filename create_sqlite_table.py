import sqlite3
import random
import string

def create_random_table_name():
    """Generate a random table name."""
    letters = string.ascii_lowercase
    return 'table_' + ''.join(random.choice(letters) for i in range(10))

def create_sqlite_table():
    # Generate a random database file name
    db_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.db'
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Generate a random table name
    table_name = create_random_table_name()
    
    # Create a table with some sample columns
    create_table_query = f"""
    CREATE TABLE {table_name} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        age INTEGER,
        email TEXT UNIQUE,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )
    """
    
    cursor.execute(create_table_query)
    
    # Insert some sample data
    sample_data = [
        ('Alice Johnson', 30, 'alice@example.com'),
        ('Bob Smith', 25, 'bob@example.com'),
        ('Charlie Brown', 35, 'charlie@example.com')
    ]
    
    insert_query = f"INSERT INTO {table_name} (name, age, email) VALUES (?, ?, ?)"
    cursor.executemany(insert_query, sample_data)
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"Created table '{table_name}' in database '{db_name}'")
    print(f"Inserted {len(sample_data)} sample records")

if __name__ == "__main__":
    create_sqlite_table()