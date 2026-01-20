from flask import Flask, jsonify
import sys

app = Flask(__name__)

@app.route('/ping', methods=['GET'])
def ping():
    return jsonify({"message": "pong"})

def main():
    app.run(host='0.0.0.0', port=8080)

if __name__ == "__main__":
    main()
