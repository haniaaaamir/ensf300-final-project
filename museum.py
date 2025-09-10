import mysql.connector
import os

def connect_to_database(user, password):
  return mysql.connector.connect(
    host="localhost",
    user=user,
    password=password,
    database="ArtsMuseum"
  )

def login():
  print("\nWelcome to the Museum Database Management System")
  print("Please log in to continue.")
  user = input("Enter your username: ")
  password = input("Enter your password: ")

  try:
    conn = connect_to_database(user, password)
    print("\nLogin succcessful!")
    role_selection(user, password)
  except mysql.connector.Error as e:
    print(f"Error: {e}")
    print("Login failed. Please try again.\n")
    login()

def role_selection(user, password):
  print("\nSelect your role:")
  print("1. Admin")
  print("2. Data Entry")
  print("3. Guest")
  print("4. Exit")
  role = input("Choose your role (1-4): ")
  if role == '1' and user == 'admin_user':
    admin_interface(user, password)
  elif role == '2' and user == 'data_user':
    data_entry_interface(user, password)
  elif role == '3' and user == 'guest_user':
    browsing_interface(user, password)
  elif role == '4':
    print("Goodbye!")
    exit()
  else: 
    print("Unauthorized access for this role or invalid choice.")
    role_selection(user, password)

def admin_interface(user, password):
  conn = connect_to_database(user, password)
  cursor = conn.cursor()
  print("\nAdmin Interface")
  print("1. Execute SQL Command")
  print("2. Run SQL Script")
  print("3. Back to Login")
  choice = input("Select an option (1-3): ")
  if choice == '1':
    sql_command = input("Enter your SQL command: ")
    try:
      cursor.execute(sql_command)
      conn.commit()
      print("SQL command executed successfully.")
    except mysql.connector.Error as e:
      print(f"Error: {e}")
  elif choice == '2':
    script_path = input("Enter the path to the SQL script: ")
    if os.path.exists(script_path):
      try:
        with open(script_path, 'r') as script:
          cursor.execute(script.read(), multi=True)
        conn.commit()
        print("SQL script executed successfully.")
      except mysql.connector.Error as e:
        print(f"Error: {e}")
    else:
      print("File not found.")
  elif choice == '3':
    login()
  else:
    print("Invalid choice, try again.")
  admin_interface(user, password)

def data_entry_interface(user, password):
  conn = connect_to_database(user, password)
  cursor = conn.cursor()
  print("\nData Entry Interface")
  print("1. Search Data")
  print("2. Insert Data")
  print("3. Update Data")
  print("4. Delete Data")
  print("5. Back to Login")
  choice = input("Select an option (1-5): ")
  if choice == '1':
    search_data(cursor)
  elif choice == '2':
    insert_data(cursor, conn)
  elif choice == '3':
    update_data(cursor, conn)
  elif choice == '4':
    delete_data(cursor, conn)
  elif choice == '5':
    login()
  else:
    print("Invalid choice, try again.")
  data_entry_interface(user, password)

def search_data(cursor):
  table = input("Enter the table to search (ex. ART_OBJECT, ARTIST): ")
  column = input("Enter the column to filter by (ex. artist_name): ")
  value = input("Enter the value to search for: ")
  try:
    query = f"SELECT * FROM {table} WHERE {column} LIKE %s"
    cursor.execute(query, (f"%{value}%",))
    results = cursor.fetchall()
    for row in results:
      print(row)
  except mysql.connector.Error as e:
    print(f"Error: {e}")

def insert_data(cursor, conn):
  table = input("Enter the table to insert into: ")
  columns = input("Enter the column names (seperate by comma): ")
  values = input("Enter the values (seperate by comma): ")
  try:
    query = f"INSERT INTO {table} ({columns}) VALUES ({', '.join(['%s'] * len(values.split(',')))})"
    cursor.execute(query, tuple(values.split(',')))
    conn.commit()
    print("Data inserted successfully.")
  except mysql.connector.Error as e:
    print(f"Error: {e}")

def update_data(cursor, conn):
  table = input("Enter the table to update: ")
  column = input("Enter the column to update: ")
  new_value = input("Enter the new value: ")
  condition = input("Enter the condition (ex. Id_no='A01'): ")
  try:
    query = f"UPDATE {table} SET {column} = %s WHERE {condition.split('=')[0]} = %s"
    cursor.execute(query, (new_value, condition.split('=')[1].strip("'")))
    conn.commit()
    print("Data updated successfully.")
  except mysql.connector.Error as e:
    print(f"Error: {e}")

def delete_data(cursor, conn):
  table = input("Enter the table to delete from: ")
  condition = input("Enter the condition (ex. Id_no='A01'): ")
  try:
    query = f"DELETE FROM {table} WHERE {condition.split('=')[0]} = %s"
    cursor.execute(query, (condition.split('=')[1].strip("'"),))
    conn.commit()
    print("Data deleted successfully.")
  except mysql.connector.Error as e:
    print(f"Error: {e}")

def browsing_interface(user, password):
  conn = connect_to_database(user, password)
  cursor = conn.cursor()
  print("\nBrowsing Interface")
  print("1. Browse Art Objects")
  print("2. Browse Exhibitions")
  print("3. Back to Login")
  choice = input("Select an option (1-3): ")
  if choice == '1':
    try:
      cursor.execute("SELECT * FROM ART_OBJECT")
      results = cursor.fetchall()
      for row in results:
        print(row)
    except mysql.connector.Error as e:
      print(f"Error: {e}")
  elif choice == '2':
    try:
      cursor.execute("SELECT * FROM EXHIBITION")
      results = cursor.fetchall()
      for row in results:
        print(row)
    except mysql.connector.Error as e:
      print(f"Error: {e}")
  elif choice == '3':
    login()
  else:
    print("Invalid choice, try again.")
  browsing_interface(user, password)

if __name__ == "__main__":
  login()
  
    
  



















