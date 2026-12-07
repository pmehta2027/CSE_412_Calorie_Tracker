# CSE 412 Calorie Tracker

A Flask web app backed by PostgreSQL. Users can sign in, view meals by date, and add or delete meal records.

## Prerequisites

- Git
- Python 3.10 or later
- PostgreSQL with the `createdb` and `psql` command-line tools

Start PostgreSQL before running the setup commands. These commands are for macOS and Linux.

## 1. Clone the repository and install dependencies

```bash
git clone https://github.com/pmehta2027/CSE_412_Calorie_Tracker.git
cd CSE_412_Calorie_Tracker

python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
```

## 2. Create and initialize the database

```bash
createdb calorie_tracker
psql -X -v ON_ERROR_STOP=1 --single-transaction -d calorie_tracker \
  -f sql/01_schema.sql -f sql/02_seed.sql
```

These commands create the tables, load the sample data, and verify the database setup.

Verify the database setup:

```bash
psql -X -v ON_ERROR_STOP=1 -d calorie_tracker -f sql/03_verify.sql
```

## 3. Configure and start Flask

Run these commands in the same terminal where the virtual environment is active:

```bash
export DATABASE_URL='dbname=calorie_tracker'
export FLASK_SECRET_KEY="$(python -c 'import secrets; print(secrets.token_hex(32))')"
python -m flask --app app run
```

If PostgreSQL requires a specific host or role, use the same connection settings for `createdb`, `psql`, and `DATABASE_URL`.

## 4. Verify the app

Open [http://127.0.0.1:5000](http://127.0.0.1:5000). This will take you to the login page.

Sign in as `user1` using the local demo password given by the team. Once you sign in you should see the **Meals** page. The **Add Meal** form should list foods from the seed data.
