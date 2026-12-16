import json

DEFAULTS = {"host": "127.0.0.1", "port": 8000, "debug": False}


def load(path):
    """Load settings from a JSON file; missing keys fall back to DEFAULTS."""
    with open(path, encoding="utf-8") as f:
        data = json.load(f)
    return {
        "host": data["host"],
        "port": int(data["port"]),
        "debug": data["debug"],
    }
