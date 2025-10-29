import sqlite3
import os
import random
import string

def create_sqlite_table():
    """
    Creates a SQLite database and table with sample data.
    """
    # Generate a random database name
    db_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.db'
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Create a sample table
    table_name = ''.join(random.choices(string.ascii_lowercase, k=8))
    create_table_query = f"""
    CREATE TABLE IF NOT EXISTS {table_name} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT UNIQUE,
        age INTEGER,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )
    """
    
    cursor.execute(create_table_query)
    
    # Insert some sample data
    sample_data = [
        ('John Doe', 'john@example.com', 30),
        ('Jane Smith', 'jane@example.com', 25),
        ('Bob Johnson', 'bob@example.com', 35),
        ('Alice Williams', 'alice@example.com', 28)
    ]
    
    insert_query = f"INSERT INTO {table_name} (name, email, age) VALUES (?, ?, ?)"
    cursor.executemany(insert_query, sample_data)
    
    # Commit changes and close connection
    conn.commit()
    
    print(f"Database '{db_name}' created successfully!")
    print(f"Table '{table_name}' created with {len(sample_data)} sample records.")
    
    # Display the records
    cursor.execute(f"SELECT * FROM {table_name}")
    records = cursor.fetchall()
    
    print("\nSample records:")
    for record in records:
        print(record)
    
    conn.close()

if __name__ == "__main__":
    create_sqlite_table()