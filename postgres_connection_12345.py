import psycopg2
from psycopg2 import sql
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"postgres_connection_{random_string}.py"

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host (str): PostgreSQL server host
        database (str): Database name
        user (str): Username
        password (str): Password
        port (int): Port number (default 5432)
    
    Returns:
        connection: psycopg2 connection object
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def execute_query(connection, query):
    """
    Execute a SQL query on the provided connection
    
    Args:
        connection: psycopg2 connection object
        query (str): SQL query to execute
    
    Returns:
        results: Query results or None if error
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # If it's a SELECT query, fetch results
        if query.strip().upper().startswith("SELECT"):
            results = cursor.fetchall()
            return results
        else:
            # For INSERT, UPDATE, DELETE, etc., commit the transaction
            connection.commit()
            print("Query executed successfully!")
            return None
            
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        connection.rollback()
        return None

def main():
    """
    Main function to demonstrate PostgreSQL connection
    """
    # Database connection parameters
    # Note: These are examples - you'll need to replace with your actual database credentials
    db_config = {
        'host': 'localhost',      # Replace with your host
        'database': 'your_db',    # Replace with your database name
        'user': 'your_user',      # Replace with your username
        'password': 'your_password',  # Replace with your password
        'port': 5432              # Default PostgreSQL port
    }
    
    # Connect to PostgreSQL
    conn = connect_to_postgres(**db_config)
    
    if conn:
        # Example: Execute a simple query
        results = execute_query(conn, "SELECT version();")
        if results:
            print("PostgreSQL version:", results[0][0])
        
        # Close the connection
        conn.close()
        print("Connection closed.")
    else:
        print("Failed to connect to the database.")

if __name__ == "__main__":
    main()