# A silver cup and five towns

First read `Grace_writes.pdf`, and count the cards. Then choose one way. Leave the files of parts 2 and 3 closed until then.

## Way 1: dbt

1. You need Python 3.14, 3.13, 3.12 or 3.11. Python 3.15 does not work yet. Open a terminal and type `python3.14 --version`, or on Windows `py -3.14 --version`. If you see a version, you have it.
2. If not, try 3.13, 3.12 and 3.11. If you have one, type its number in place of 3.14 below. If you have none, get 3.14 free from https://www.python.org/downloads/release/python-31411/ (macOS installer, or Windows installer 64-bit), and open a new terminal.
3. In the terminal, go to the folder `project` and type these lines:

```
python3.14 -m venv .venv
.venv/bin/pip install -r requirements.txt
.venv/bin/dbt seed
.venv/bin/dbt run
```

On Windows, type these:

```
py -3.14 -m venv .venv
.venv\Scripts\pip install -r requirements.txt
.venv\Scripts\dbt seed
.venv\Scripts\dbt run
```

You are ready when the last line has "Done. PASS=4" and "ERROR=0" in it. If the set-up fails, take way 2.

| After `.venv/bin/dbt` or `.venv\Scripts\dbt` | What it does |
|---|---|
| `seed` | reads the CSV files in `seeds/`, again after each change |
| `run` | builds the models, again after each change |
| `test` | runs the tests, on the tables of the last `run` |
| `show --select one_saturday --limit 50` | shows a model, a CSV file or what a test found |

A new model is a new file in `models/`, such as `my_model.sql`. A new test is a file in `tests/`. Open all files in a text editor. A spreadsheet can change the dates.

## Way 2: the page

Open `workbench.html` in your browser. Choose Seed, then Run. You are ready when it says "Done. PASS=4". The buttons do the same as the commands. Choose Keep a copy at the end of each day.
