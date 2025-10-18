from fastapi import FastAPI, HTTPException, Path
from fastapi.middleware.cors import CORSMiddleware
import mysql.connector
from mysql.connector import Error

app = FastAPI(title="FlowMatic API", version="1.0.0")

# Enable CORS so frontend can fetch data
app.add_middleware(
    CORSMiddleware,
    # For local development it's convenient to allow all origins. In
    # production restrict this to your deployed frontend hosts.
    allow_origins=["*", "http://localhost:5500", "http://127.0.0.1:5500"],  # Frontend served here
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Database connection
def get_db_connection():
    return mysql.connector.connect(
        host="localhost",
        port=3306,
        user="root",            # Your MySQL username
        password="ibrahim2002@",# Your MySQL password
        database="FlowMatic_Db" # Your database
    )

# Generic function to fetch all rows from a table
def fetch_all(table_name):
    try:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute(f"SELECT * FROM {table_name}")
        return cursor.fetchall()
    except Error as e:
        raise HTTPException(status_code=500, detail=str(e))
    finally:
        if conn.is_connected():
            cursor.close()
            conn.close()

# Routes for all tables
@app.get("/users", tags=["Users"])
def get_users():
    return fetch_all("Users")

@app.get("/suppliers", tags=["Suppliers"])
def get_suppliers():
    return fetch_all("Suppliers")

@app.get("/products", tags=["Products"])
def get_products():
    return fetch_all("Products")

@app.get("/sales", tags=["Sales"])
def get_sales():
    return fetch_all("Sales")

@app.get("/stock-transactions", tags=["StockTransactions"])
def get_stock_transactions():
    return fetch_all("StockTransactions")


@app.post("/login", tags=["Auth"])
def login(credentials: dict):
    """Simple login endpoint. Expects JSON {"email": "...", "password": "..."}.

    Assumption: `Users` table has columns named `Email` and `Password`.
    """
    email = credentials.get("email")
    password = credentials.get("password")
    if not email or not password:
        raise HTTPException(status_code=400, detail="Email and password required")

    try:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM Users WHERE Email=%s AND Password=%s", (email, password))
        user = cursor.fetchone()
        if user:
            return {"success": True, "user": user}
        return {"success": False, "message": "Invalid email or password"}
    except Error as e:
        raise HTTPException(status_code=500, detail=str(e))
    finally:
        if conn.is_connected():
            cursor.close()
            conn.close()
