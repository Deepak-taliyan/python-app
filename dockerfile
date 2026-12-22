from python:3.12-slim

workdir /app
copy . .

run apt update 
run apt install -y pkg-config python3-dev default-libmysqlclient-dev build-essential
run pip install mysqlclient

run pip install -r requirements.txt
cmd ["python","app.py"]
