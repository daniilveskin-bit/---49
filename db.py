import mysql.connector

db_config = {
    "host": "localhost",
    "user": "root",
    "password": "1234",
    "database": "polka_db"
}

def get_db():
    return mysql.connector.connect(**db_config)