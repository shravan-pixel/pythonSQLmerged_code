import mysql.connector
from mysql.connector import Error


# function to connect with the database
def connect_database():
    try:
        connection = mysql.connector.connect(
            host="localhost",
            user="root",
            password="12345678",
            database="product_db"
        )

        if connection.is_connected():
            print("Database connected successfully!")
            return connection

    except Error as e:
        print("Error in database connection:", e)

    return None


# function to add a new product
def insert_product(cursor, connection):
    print("\n--- Add New Product ---")

    name = input("Enter product name: ")
    price = float(input("Enter product price: "))
    stock = int(input("Enter product stock: "))

    query = """
    INSERT INTO products (name, price, stock)
    VALUES (%s, %s, %s)
    """

    cursor.execute(query, (name, price, stock))
    connection.commit()

    print("Product added successfully!")


# function to show all the products
def display_products(cursor):
    print("\n--- All Products ---")

    cursor.execute("SELECT * FROM products")
    products = cursor.fetchall()

    if not products:
        print("No products available in the database.")
        return

    for product in products:
        print("--------------------------------")
        print("Product ID:", product[0])
        print("Product Name:", product[1])
        print("Price:", product[2])
        print("Stock:", product[3])
        print("Date Added:", product[4])


# function to search for a product using its ID
def search_product(cursor):
    print("\n--- Search Product ---")

    product_id = int(input("Enter product ID: "))

    query = "SELECT * FROM products WHERE id = %s"
    cursor.execute(query, (product_id,))

    product = cursor.fetchone()

    if product:
        print("\nProduct found!")
        print("ID:", product[0])
        print("Name:", product[1])
        print("Price:", product[2])
        print("Stock:", product[3])
        print("Date Added:", product[4])

    else:
        print("Product not found.")


# function to change the details of an existing product
def update_product(cursor, connection):
    print("\n--- Update Product ---")

    product_id = int(input("Enter product ID: "))

    cursor.execute(
        "SELECT * FROM products WHERE id = %s",
        (product_id,)
    )

    product = cursor.fetchone()

    if product:
        print("Current product name:", product[1])

        name = input("Enter new product name: ")
        price = float(input("Enter new price: "))
        stock = int(input("Enter new stock: "))

        query = """
        UPDATE products
        SET name = %s, price = %s, stock = %s
        WHERE id = %s
        """

        cursor.execute(
            query,
            (name, price, stock, product_id)
        )

        connection.commit()
        print("Product updated successfully!")

    else:
        print("Product not found.")


# function to delete a product from the database
def delete_product(cursor, connection):
    print("\n--- Delete Product ---")

    product_id = int(input("Enter product ID: "))

    cursor.execute(
        "SELECT * FROM products WHERE id = %s",
        (product_id,)
    )

    product = cursor.fetchone()

    if product:
        confirm = input(
            "Are you sure you want to delete this product? (yes/no): "
        )

        if confirm.lower() == "yes":
            cursor.execute(
                "DELETE FROM products WHERE id = %s",
                (product_id,)
            )

            connection.commit()
            print("Product deleted successfully!")

        else:
            print("Delete operation cancelled.")

    else:
        print("Product not found.")


# main function to run the program
def main():

    connection = connect_database()

    if connection is None:
        return

    cursor = connection.cursor()

    while True:

        print("\n================================")
        print("     PRODUCT MANAGEMENT SYSTEM")
        print("================================")
        print("1. Insert Product")
        print("2. Display All Products")
        print("3. Search Product")
        print("4. Update Product")
        print("5. Delete Product")
        print("6. Exit")
        print("================================")

        choice = input("Enter your choice (1-6): ")

        try:
            if choice == "1":
                insert_product(cursor, connection)

            elif choice == "2":
                display_products(cursor)

            elif choice == "3":
                search_product(cursor)

            elif choice == "4":
                update_product(cursor, connection)

            elif choice == "5":
                delete_product(cursor, connection)

            elif choice == "6":
                print("Thank you for using the program!")
                break

            else:
                print("Invalid choice. Please select between 1 and 6.")

        except ValueError:
            print("Please enter valid numbers.")

        except Error as e:
            connection.rollback()
            print("Something went wrong:", e)

    cursor.close()
    connection.close()

    print("Database connection closed.")


# starting the program
if __name__ == "__main__":
    main()