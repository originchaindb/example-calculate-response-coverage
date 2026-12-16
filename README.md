# Calculate response coverage

**Public surveys** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3109) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#calculate-response-coverage)

**Did everyone answer the question?** A survey team has four invitations. Counting the forms as answers would make the poll look more complete than it is.

Imagine an empty checkbox beside each name. Both yes and no count as answers. A blank needs its own category.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-calculate-response-coverage.git
cd example-calculate-response-coverage
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | district | reply |
| --- | --- | --- |
| A | West | Yes |
| B | West | NULL |
| C | South | No |
| D | South | Yes |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.forms` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT COUNT(*) AS invited
FROM unishop.forms;
```

Count every row with a star. Four people received a form, including the person who skipped the question.

### 2. Answer the question

```sql
SELECT COUNT(reply) AS answered
FROM unishop.forms;
```

Count the reply column instead. Only three replies have a value. A no still counts.

```json
[
  {
    "answered": 3
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Change the blank to No. The answered count grows even though the number of yes votes stays fixed.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
