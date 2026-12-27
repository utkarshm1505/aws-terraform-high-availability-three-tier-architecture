import os
import socket
from flask import Flask, jsonify
import pymysql

app = Flask(__name__)

DB_HOST = os.environ["DB_HOST"]
DB_NAME = os.environ["DB_NAME"]
DB_USER = os.environ["DB_USER"]
DB_PASSWORD = os.environ["DB_PASSWORD"]


def get_connection():
    return pymysql.connect(
        host=DB_HOST,
        user=DB_USER,
        password=DB_PASSWORD,
        database=DB_NAME,
        connect_timeout=5,
        read_timeout=5,
        write_timeout=5,
        cursorclass=pymysql.cursors.DictCursor,
        autocommit=True,
    )


@app.get("/health")
def health():
    return "healthy", 200


@app.get("/")
def home():
    try:
        connection = get_connection()
        try:
            with connection.cursor() as cursor:
                cursor.execute(
                    "CREATE TABLE IF NOT EXISTS visits ("
                    "id INT AUTO_INCREMENT PRIMARY KEY, "
                    "visited_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)"
                )
                cursor.execute("INSERT INTO visits () VALUES ()")
                cursor.execute("SELECT COUNT(*) AS total FROM visits")
                result = cursor.fetchone()
        finally:
            connection.close()

        hostname = socket.gethostname()
        return f"""
        <!doctype html>
        <html>
          <head>
            <title>Three-Tier AWS Demo</title>
            <meta name="viewport" content="width=device-width, initial-scale=1">
            <style>
              body {{ font-family: Arial, sans-serif; margin: 50px auto; max-width: 760px;
                     padding: 24px; background: #f4f7fb; color: #172033; }}
              .card {{ background: white; padding: 28px; border-radius: 12px;
                       box-shadow: 0 4px 18px #00000012; }}
              h1 {{ color: #1769aa; }}
              code {{ background: #eef2f7; padding: 4px 8px; border-radius: 5px; }}
            </style>
          </head>
          <body>
            <div class="card">
              <h1>Three-Tier AWS Infrastructure is Running!</h1>
              <p>Request served by an EC2 instance behind an Application Load Balancer.</p>
              <p><strong>Instance:</strong> <code>{hostname}</code></p>
              <p><strong>Database:</strong> Connected to private Amazon RDS MySQL.</p>
              <p><strong>Database visit records:</strong> {result["total"]}</p>
              <p>Architecture: Route 53 (optional) → ALB → EC2 Auto Scaling → RDS</p>
            </div>
          </body>
        </html>
        """, 200
    except Exception:
        app.logger.exception("Database request failed")
        return jsonify({"status": "error", "message": "Database connection failed"}), 503


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
