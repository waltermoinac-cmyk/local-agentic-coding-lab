import json

from settings import load


def write(tmp_path, data):
    p = tmp_path / "settings.json"
    p.write_text(json.dumps(data), encoding="utf-8")
    return p


def test_full_file(tmp_path):
    assert load(write(tmp_path, {"host": "0.0.0.0", "port": "9000", "debug": True})) == {
        "host": "0.0.0.0", "port": 9000, "debug": True}


def test_missing_keys_use_defaults(tmp_path):
    assert load(write(tmp_path, {"port": 9000})) == {
        "host": "127.0.0.1", "port": 9000, "debug": False}


def test_unknown_keys_are_ignored(tmp_path):
    assert load(write(tmp_path, {"colour": "red"}))["port"] == 8000
