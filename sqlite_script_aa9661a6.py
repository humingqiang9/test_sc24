#!/usr/bin/env python3
"""
This script creates a SQLite database and a sample table.
"""

import sqlite3

def create_database_and_table():
    """Create a SQLite database and a sample users table."""
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect('sample_database.db')
    cursor = conn.cursor()
    
    # Create a sample table
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            age INTEGER,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    print("Table 'users' created successfully!")
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print("Database connection closed.")

if __name__ == "__main__":
    create_database_and_table()
    print("SQLite table creation script executed successfully!")