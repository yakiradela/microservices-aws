from flask import Flask, jsonify
from sqlalchemy import create_engine 

import os 

app = Flask(__name__)

DB_USER = os.getenv("DB_USERNAME","admin")
DB_HOST = os.getenv("DB_HOST", "localhost")
DB_NAME = os.getenv("DB_NAME","microservice_db")

def read_secret(path):
    try:
        with open(path, 'r')as file:
            return file.read().strip()
    except Exception as a:
        print(f"Error reading secret from {path}: {e}")
        return None 

DB_PASS = read_secret("/mnt/secret-store/password")

DATABASE_URL = f"postgresql+psycopg2://{DB_USER}:{DB_PASS}@{DB_HOST}/{DB_NAME}"
engine = create_engine(DATABASE_URL)

@app.route('/')
def index():
    with engine.connect() as connection:
        version = connection.execute("SELECT version();").fetchone()[0]
    return jsonify({"message": "Backend service is up and running!", "db_version": version})

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
        
