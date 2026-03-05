import mariadb
import sys
from sshtunnel import SSHTunnelForwarder

# SSH Tunnel Configuration to Connect to Turing
SSH_HOST = 'turing.cs.olemiss.edu'
SSH_PORT = 22 
SSH_USER = 'YOUR_WEB_ID'
SSH_PASSWORD = 'YOUR_TURING_PASSWORD'

# MariaDB Configuration on Turing
DB_REMOTE_HOST = '127.0.0.1' # localhost
DB_REMOTE_PORT = 3306 # Standard MariaDB port
DB_USER = 'YOUR_WEB_ID'
DB_PASSWORD = 'YOUR_MARIADB_PASSWORD'
DB_NAME = 'YOUR_WEB_ID'

LOCAL_PORT = 3307 # A local port on your machine to forward to (can be any available port)

try:
    # Establish SSH tunnel
    with SSHTunnelForwarder(
        (SSH_HOST, SSH_PORT),
        ssh_username=SSH_USER,
        ssh_password=SSH_PASSWORD,
        remote_bind_address=(DB_REMOTE_HOST, DB_REMOTE_PORT),
        local_bind_address=('127.0.0.1', LOCAL_PORT) # Bind to local port
    ) as tunnel:
        print(f"SSH tunnel established on local port {tunnel.local_bind_port}")

        # Connect to MariaDB via the local tunnel port
        conn = mariadb.connect(
            user=DB_USER,
            password=DB_PASSWORD,
            host='127.0.0.1', # Connect to the local address
            port=tunnel.local_bind_port, # Use the forwarded local port
            database=DB_NAME
        )
  
        # Use the connection to execute query
        cursor = conn.cursor()
        cursor.execute("SELECT title, author FROM manga") # Do NOT include the semicolon (;)                                                                                                       
        
        for title, author in cursor: 
            print(f"{title} by {author}")
   
        # Close the cursor and connection
        cursor.close()
        conn.close()

except mariadb.Error as e:
    print(f"MariaDB error: {e}")
    sys.exit(1)
except Exception as e:
    print(f"An error occurred: {e}")
