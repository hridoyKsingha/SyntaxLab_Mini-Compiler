
from pathlib import Path
import subprocess

from flask import Flask, request, jsonify, send_from_directory

PROJECT_DIR = Path(__file__).resolve().parent.parent
FRONTEND_DIR = PROJECT_DIR / "frontend"
COMPILER_PATH = PROJECT_DIR / "src" / "parser" / "parser.exe"

app = Flask(
    __name__,
    static_folder=str(FRONTEND_DIR),
    static_url_path=""
)

app.config["MAX_CONTENT_LENGTH"] = 1024 * 1024


@app.route("/")
def home():
    return send_from_directory(str(FRONTEND_DIR), "index.html")


@app.route("/compile", methods=["POST"])
def compile_code():

    data = request.get_json(silent=True)

    if not data or "code" not in data:
        return jsonify({"error": "No source code provided!"}), 400

    source_code = data["code"]

    if not isinstance(source_code, str) or not source_code.strip():
        return jsonify({"error": "Source code cannot be empty!"}), 400

    if not COMPILER_PATH.exists():
        return jsonify({
            "error": "Compiler executable not found. Please compile SyntaxLab first."
        }), 500

    try:
        result = subprocess.run(
            [str(COMPILER_PATH)],
            input=source_code,
            text=True,
            capture_output=True,
            cwd=str(PROJECT_DIR),
            timeout=10
        )

        return jsonify({
            "output": result.stdout,
            "error": result.stderr,
            "return_code": result.returncode
        })

    except subprocess.TimeoutExpired:
        return jsonify({"error": "Compilation timed out!"}), 408

    except Exception as e:
        return jsonify({"error": str(e)}), 500


if __name__ == "__main__":
    app.run(
        host="127.0.0.1",
        port=5000,
        debug=False
    )
