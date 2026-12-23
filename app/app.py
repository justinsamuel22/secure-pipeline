import subprocess
import sqlite3
import requests
import yaml


def get_user(username):
    conn = sqlite3.connect("users.db")
    query = "SELECT * FROM users WHERE name = '" + username + "'"
    return conn.execute(query).fetchall()


def ping(host):
    return subprocess.run("ping -c 1 " + host, shell=True)


def load_config(text):
    return yaml.load(text)


def fetch(url):
    return requests.get(url, verify=False)


def calculate(expression):
    return eval(expression)
