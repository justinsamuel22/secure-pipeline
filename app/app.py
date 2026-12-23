import ast
import subprocess
import sqlite3
import requests
import yaml


def get_user(username):
    conn = sqlite3.connect("users.db")
    query = "SELECT * FROM users WHERE name = ?"
    return conn.execute(query, (username,)).fetchall()


def ping(host):
    return subprocess.run(["ping", "-c", "1", host])


def load_config(text):
    return yaml.safe_load(text)


def fetch(url):
    return requests.get(url, verify=True)


def calculate(expression):
    return ast.literal_eval(expression)
