#!/usr/bin/env python3
"""
Python script to connect to PostgreSQL using psycopg2
"""

import psycopg2
from psycopg2 import sql
import os


def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    Connection parameters can be provided via environment variables or hardcoded
    """
    try:
        # Connection parameters - you can modify these as needed
        connection_params = {
            'host': os.getenv('DB_HOST', 'localhost'),
            'database': os.getenv('DB_NAME', 'postgres'),
            'user': os.getenv('DB_USER', 'postgres'),
            'password': os.getenv('DB_PASSWORD', 'password'),
            'port': os.getenv('DB_PORT', '5432')
        }
        
        # Establish the connection
        conn = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = conn.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        conn.close()
        
        print("Connection closed.")
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False
    except Exception as e:
        print(f"Unexpected error: {e}")
        return False


def execute_query(conn, query, params=None):
    """
    Execute a query with optional parameters
    """
    try:
        cursor = conn.cursor()
        cursor.execute(query, params)
        if query.strip().upper().startswith("SELECT"):
            result = cursor.fetchall()
            return result
        else:
            conn.commit()
            return cursor.rowcount
    except psycopg2.Error as e:
        print(f"Database error: {e}")
        conn.rollback()
        return None
    finally:
        cursor.close()


if __name__ == "__main__":
    # Test the connection
    success = connect_to_postgres()
    
    if success:
        print("Successfully connected to the database!")
    else:
        print("Failed to connect to the database.")