import psycopg2
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    Make sure to update the connection parameters according to your setup
    """
    try:
        # Connection parameters - update these according to your PostgreSQL setup
        connection = psycopg2.connect(
            host="localhost",          # Your PostgreSQL host
            database="your_database",  # Your database name
            user="your_username",      # Your PostgreSQL username
            password="your_password",  # Your PostgreSQL password
            port="5432"               # Default PostgreSQL port
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        print("PostgreSQL connection is closed.")
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False

if __name__ == "__main__":
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving PostgreSQL connection script to: {random_filename}")
    
    # Write the script content to the randomly named file
    script_content = '''import psycopg2

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    Make sure to update the connection parameters according to your setup
    """
    try:
        # Connection parameters - update these according to your PostgreSQL setup
        connection = psycopg2.connect(
            host="localhost",          # Your PostgreSQL host
            database="your_database",  # Your database name
            user="your_username",      # Your PostgreSQL username
            password="your_password",  # Your PostgreSQL password
            port="5432"               # Default PostgreSQL port
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        print("PostgreSQL connection is closed.")
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False

if __name__ == "__main__":
    connect_to_postgres()
'''
    
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Successfully created {random_filename}")
    
    # Also run the connection function in this script
    connect_to_postgres()