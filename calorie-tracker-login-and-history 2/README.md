# CSE 412 Calorie Tracker

Phase 02 implements the calorie tracker database in PostgreSQL. It stores users, food categories, nutritional information, meals, and nutrition goals.

## Run locally

From the repository root, use PostgreSQL's command-line tools to create a fresh demo database and load the schema and sample data.

```sh
createdb calorie_tracker
psql -X -v ON_ERROR_STOP=1 --single-transaction -d calorie_tracker \
  -f sql/01_schema.sql -f sql/02_seed.sql
psql -X -v ON_ERROR_STOP=1 -d calorie_tracker -f sql/03_verify.sql
```

The seed script uses IDs assigned by the fresh database and includes placeholder demo passwords.

## Run the CRUD examples

```sh
psql -X -v ON_ERROR_STOP=1 --single-transaction -d calorie_tracker \
  -f sql/04_crud_examples.sql
```

The examples show a user's meal history, calculate daily calories, insert two meals, update a calorie goal, and delete one of the inserted meals. Run them once on a fresh copy of the sample data. They change the demo database.
