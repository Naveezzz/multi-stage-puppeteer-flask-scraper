from flask import Flask, jsonify
import json

app = Flask(__name__)

SCRAPED_FILE = "scraped_data.json"

@app.route("/")
def home():
    try:
        with open(SCRAPED_FILE, "r") as f:
            data = json.load(f)
        return jsonify(data)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
