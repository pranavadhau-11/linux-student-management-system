from flask import Flask, request, redirect, url_for
import mysql.connector
import os
from mysql.connector import Error

app = Flask(__name__)

# Read database settings from environment variables
DB_CONFIG = {
    "host": os.getenv("DB_HOST", "localhost"),
    "user": os.getenv("DB_USER", "studentapp"),
    "password": os.getenv("DB_PASSWORD"),
    "database": os.getenv("DB_NAME", "student_portal")
}


def get_db_connection():
    return mysql.connector.connect(**DB_CONFIG)


@app.route("/")
def home():
    try:
        connection = get_db_connection()
        cursor = connection.cursor(dictionary=True)

        cursor.execute(
            "SELECT id, name, email, course, created_at "
            "FROM students ORDER BY id DESC"
        )

        students = cursor.fetchall()

        cursor.close()
        connection.close()

        rows = ""

        for student in students:
            rows += f"""
            <tr>
                <td>{student['id']}</td>
                <td>{student['name']}</td>
                <td>{student['email']}</td>
                <td>{student['course']}</td>
                <td>{student['created_at']}</td>
            </tr>
            """

        return f"""
        <!DOCTYPE html>
        <html>
        <head>
            <title>Student Management System</title>
            <style>
                body {{
                    font-family: Arial;
                    margin: 40px;
                    background: #f4f6f8;
                }}
                h1 {{ color: #183153; }}
                form, table {{
                    background: white;
                    padding: 20px;
                    margin-bottom: 25px;
                    width: 100%;
                }}
                input {{
                    padding: 10px;
                    margin: 5px;
                }}
                button {{
                    padding: 10px 20px;
                    background: #1769aa;
                    color: white;
                    border: 0;
                    cursor: pointer;
                }}
                table {{ border-collapse: collapse; }}
                th, td {{
                    border: 1px solid #ccc;
                    padding: 10px;
                    text-align: left;
                }}
                th {{ background: #dce8f5; }}
            </style>
        </head>
        <body>
            <h1>Student Management System</h1>

            <h2>Add New Student</h2>

            <form method="POST" action="/add">
                <input name="name" placeholder="Student Name" required>
                <input name="email" type="email"
                       placeholder="Email Address" required>
                <input name="course" placeholder="Course" required>
                <button type="submit">Add Student</button>
            </form>

            <h2>Student Records</h2>

            <table>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Course</th>
                    <th>Created At</th>
                </tr>
                {rows}
            </table>

            <p>Application: Python Flask | Database: MySQL</p>
        </body>
        </html>
        """

    except Error as error:
        return f"Database connection error: {error}", 500


@app.route("/add", methods=["POST"])
def add_student():
    name = request.form.get("name", "").strip()
    email = request.form.get("email", "").strip()
    course = request.form.get("course", "").strip()

    if not name or not email or not course:
        return "All fields are required.", 400

    try:
        connection = get_db_connection()
        cursor = connection.cursor()

        sql = """
            INSERT INTO students (name, email, course)
            VALUES (%s, %s, %s)
        """

        cursor.execute(sql, (name, email, course))
        connection.commit()

        cursor.close()
        connection.close()

        return redirect(url_for("home"))

    except Error as error:
        return f"Unable to add student: {error}", 500


@app.route("/health")
def health():
    try:
        connection = get_db_connection()
        connection.close()
        return "Application is running and MySQL connection is successful."
    except Error:
        return "Application is running, but MySQL connection failed.", 500


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=8000)

