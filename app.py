import os
from datetime import date

import psycopg
from flask import Flask, abort, redirect, render_template, request, session, url_for
from psycopg.rows import dict_row
from werkzeug.security import check_password_hash


def create_app():
    app = Flask(__name__)
    app.config.update(
        SECRET_KEY=os.environ["FLASK_SECRET_KEY"],
        DATABASE_URL=os.environ["DATABASE_URL"],
        SESSION_COOKIE_SAMESITE="Lax",
    )

    @app.get("/")
    def index():
        return redirect(url_for("meals" if session.get("user_id") else "login"))

    @app.route("/login", methods=["GET", "POST"])
    def login():
        if request.method == "GET":
            return render_template("login.html")

        username = request.form.get("username", "").strip()
        password = request.form.get("password", "")
        with psycopg.connect(app.config["DATABASE_URL"], row_factory=dict_row) as conn:
            user = conn.execute(
                "SELECT userid, password FROM app_user WHERE username = %s",
                (username,),
            ).fetchone()

        if user is None or not check_password_hash(user["password"], password):
            return render_template("login.html", error="Invalid username or password."), 401

        session.clear()
        session["user_id"] = user["userid"]
        return redirect(url_for("meals"))

    @app.post("/logout")
    def logout():
        session.clear()
        return redirect(url_for("login"))

    @app.get("/meals")
    def meals():
        user_id = session.get("user_id")
        if user_id is None:
            return redirect(url_for("login"))

        date_input = request.args.get("date", date.today().isoformat())
        try:
            selected_date = date.fromisoformat(date_input)
        except ValueError:
            return render_template(
                "meals.html", error="Enter a valid date.", selected_date=""
            ), 400

        with psycopg.connect(app.config["DATABASE_URL"], row_factory=dict_row) as conn:
            rows = conn.execute(
                """
                SELECT m.mealid, m.mealtype, f.foodname, f.calories
                FROM meal AS m
                LEFT JOIN meal_food AS mf ON mf.mealid = m.mealid
                LEFT JOIN food AS f ON f.foodid = mf.foodid
                WHERE m.userid = %s AND m.date = %s
                ORDER BY m.mealid, f.foodname, f.foodid
                """,
                (user_id, selected_date),
            ).fetchall()

        return render_template(
            "meals.html",
            meals=rows,
            selected_date=selected_date.isoformat(),
            total_calories=sum(row["calories"] or 0 for row in rows),
        )

    @app.route("/add_meal", methods=["GET", "POST"])
    def add_meal():
        user_id = session.get("user_id")
        if user_id is None:
            return redirect(url_for("login"))

        meal_types = ("Breakfast", "Lunch", "Dinner")
        date_input = request.values.get("date", date.today().isoformat())
        meal_type = request.form.get("meal_type", "Breakfast")
        food_ids = request.form.getlist("food_ids")
        error = None

        with psycopg.connect(app.config["DATABASE_URL"], row_factory=dict_row) as conn:
            foods = conn.execute(
                "SELECT foodid, foodname, calories FROM food ORDER BY foodname, foodid"
            ).fetchall()

            if request.method == "POST":
                try:
                    meal_date = date.fromisoformat(date_input)
                except ValueError:
                    error = "Enter a valid date."
                else:
                    if meal_type not in meal_types:
                        error = "Select a meal type."
                    elif not food_ids or not set(food_ids) <= {str(food["foodid"]) for food in foods}:
                        error = "Select at least one food from the list."

                if error is None:
                    meal = conn.execute(
                        "INSERT INTO meal (date, mealtype, userid) VALUES (%s, %s, %s) RETURNING mealid",
                        (meal_date, meal_type, user_id),
                    ).fetchone()
                    with conn.cursor() as cursor:
                        cursor.executemany(
                            "INSERT INTO meal_food (mealid, foodid) VALUES (%s, %s)",
                            [(meal["mealid"], int(food_id)) for food_id in dict.fromkeys(food_ids)],
                        )
                    return redirect(url_for("meals", date=meal_date.isoformat()))

        return render_template(
            "add_meal.html",
            foods=foods,
            meal_types=meal_types,
            selected_date=date_input,
            selected_type=meal_type,
            selected_foods=food_ids,
            error=error,
        ), 400 if error else 200

    @app.post("/delete_meal")
    def delete_meal():
        user_id = session.get("user_id")
        if user_id is None:
            return redirect(url_for("login"))

        meal_id = request.form.get("meal_id", type=int)
        if meal_id is None or not 0 < meal_id <= 2_147_483_647:
            abort(400)

        with psycopg.connect(app.config["DATABASE_URL"], row_factory=dict_row) as conn:
            deleted = conn.execute(
                "DELETE FROM meal WHERE mealid = %s AND userid = %s RETURNING date",
                (meal_id, user_id),
            ).fetchone()
            if deleted is None:
                abort(404)

        return redirect(url_for("meals", date=deleted["date"].isoformat()))

    return app
