import sqlite3
import pandas as pd
from flask import Flask, request, jsonify
from datetime import datetime

app = Flask(__name__)

DB_NAME = 'backend_expense.db'

def init_db():
    conn = sqlite3.connect(DB_NAME)
    cursor = conn.cursor()
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS expenses (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            amount REAL NOT NULL,
            category TEXT NOT NULL,
            note TEXT NOT NULL,
            date TEXT NOT NULL
        )
    ''')
    conn.commit()
    conn.close()

@app.route('/add', methods=['POST'])
def add_expense():
    data = request.json
    amount = data.get('amount')
    category = data.get('category')
    note = data.get('note')
    date = data.get('date', datetime.now().isoformat())

    conn = sqlite3.connect(DB_NAME)
    cursor = conn.cursor()
    cursor.execute(
        "INSERT INTO expenses (amount, category, note, date) VALUES (?, ?, ?, ?)",
        (amount, category, note, date)
    )
    conn.commit()
    conn.close()
    return jsonify({"message": "Expense added successfully"}), 201

@app.route('/expenses', methods=['GET'])
def get_expenses():
    conn = sqlite3.connect(DB_NAME)
    df = pd.read_sql_query("SELECT * FROM expenses", conn)
    conn.close()
    return jsonify(df.to_dict(orient='records'))

@app.route('/summary', methods=['GET'])
def get_summary():
    conn = sqlite3.connect(DB_NAME)
    df = pd.read_sql_query("SELECT * FROM expenses", conn)
    conn.close()

    if df.empty:
        return jsonify({"total": 0, "categories": {}})

    # Use pandas for analytics
    total_expense = df['amount'].sum()
    category_summary = df.groupby('category')['amount'].sum().to_dict()

    return jsonify({
        "total": float(total_expense),
        "categories": category_summary
    })

if __name__ == '__main__':
    init_db()
    # Run on all interfaces to allow emulator access
    app.run(host='0.0.0.0', port=5000, debug=True)
