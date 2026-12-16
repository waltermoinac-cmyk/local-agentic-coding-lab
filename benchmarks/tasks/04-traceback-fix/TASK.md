Running the app with a settings file that only contains `{"port": 9000}` crashes with:

```
Traceback (most recent call last):
  File "settings.py", line 11, in load
    "host": data["host"],
KeyError: 'host'
```

Fix `settings.py` so missing keys fall back to `DEFAULTS`, as its docstring says. Run
`test_settings.py` to check. Do not change the tests.
