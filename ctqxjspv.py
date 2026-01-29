#!/usr/bin/env python3
"""
PostgreSQL Connection Script using psycopg2
This script demonstrates how to connect to a PostgreSQL database
and perform basic operations.
"""

import psycopg2
from psycopg2 import Error


def connect_to_postgres(host="localhost", port=5432, database="postgres", user="postgres", password=""):
    """
    Connect to a PostgreSQL database.
    
    Args:
        host: Database host address
        port: Database port (default 5432)
        database: Database name
        user: Username
        password: Password
    
    Returns:
        connection: psycopg2 connection object
    """
    try:
        connection = psycopg2.connect(
            host=host,
            port=port,
            database=database,
            user=user,
            password=password
        )
        print("Successfully connected to PostgreSQL")
        return connection
    except Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None


def create_table(connection):
    """
    Create a sample table in the database.
    
    Args:
        connection: psycopg2 connection object
    """
    try:
        cursor = connection.cursor()
        
        # Create table query
        create_table_query = """
        CREATE TABLE IF NOT EXISTS users (
            id SERIAL PRIMARY KEY,
            name VARCHAR(100) NOT NULL,
            email VARCHAR(100) UNIQUE NOT NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );
        """
        
        cursor.execute(create_table_query)
        connection.commit()
        print("Table 'users' created successfully")
        
    except Error as e:
        print(f"Error creating table: {e}")
        connection.rollback()


def insert_user(connection, name, email):
    """
    Insert a new user into the database.
    
    Args:
        connection: psycopg2 connection object
        name: User's name
        email: User's email
    
    Returns:
        int: User ID if successful, None otherwise
    """
    try:
        cursor = connection.cursor()
        
        insert_query = """
        INSERT INTO users (name, email)
        VALUES (%s, %s)
        RETURNING id;
        """
        
        cursor.execute(insert_query, (name, email))
        user_id = cursor.fetchone()[0]
        connection.commit()
        print(f"User inserted with ID: {user_id}")
        return user_id
        
    except Error as e:
        print(f"Error inserting user: {e}")
        connection.rollback()
        return None


def fetch_users(connection):
    """
    Fetch all users from the database.
    
    Args:
        connection: psycopg2 connection object
    
    Returns:
        list: List of users
    """
    try:
        cursor = connection.cursor()
        
        select_query = "SELECT id, name, email, created_at FROM users;"
        cursor.execute(select_query)
        
        users = cursor.fetchall()
        print(f"Fetched {len(users)} users:")
        for user in users:
            print(f"  ID: {user[0]}, Name: {user[1]}, Email: {user[2]}, Created: {user[3]}")
        
        return users
        
    except Error as e:
        print(f"Error fetching users: {e}")
        return []


def close_connection(connection):
    """
    Close the database connection.
    
    Args:
        connection: psycopg2 connection object
    """
    if connection:
        connection.close()
        print("PostgreSQL connection closed")


# Example usage
if __name__ == "__main__":
    # Database connection parameters
    # Note: Replace these with your actual database credentials
    db_config = {
        "host": "localhost",
        "port": 5432,
        "database": "postgres",
        "user": "postgres",
        "password": "your_password_here"
    }
    
    # Connect to the database
    conn = connect_to_postgres(**db_config)
    
    if conn:
        # Create table
        create_table(conn)
        
        # Insert sample users
        insert_user(conn, "John Doe", "john@example.com")
        insert_user(conn, "Jane Smith", "jane@example.com")
        
        # Fetch all users
        fetch_users(conn)
        
        # Close connection
        close_connection(conn)
