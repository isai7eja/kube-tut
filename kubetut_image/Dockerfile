from python:3.13-slim

workdir /app

run pip install uvicorn fastapi

copy main.py .

cmd ["uvicorn","main:app","--host","0.0.0.0","--port","8000"]