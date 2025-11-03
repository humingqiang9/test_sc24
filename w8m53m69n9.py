import psycopg2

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
