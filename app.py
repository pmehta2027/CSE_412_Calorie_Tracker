from flask import Flask, render_template, request, redirect
import psycopg2

app = Flask(__name__)

conn = psycopg2.connect(
  dbname="mealtracker",
  user="postgres",
  password="YOUR_PASSWORD",
  host="localhost",
  port="5432"
)

conn.autocommit = True

@app.route('/login')
def login():


@app.route('/meals')
def meals():


@app.route('/delete_meal')
def delete_meal():


@app.route('/add_meal')
def add_meal():


@app.route('/goals')
def goals():
