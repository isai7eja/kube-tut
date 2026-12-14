from fastapi import FastAPI
import os
app = FastAPI()
@app.get("/health")
def health():
    return {"status": "healthy"}
@app.get("/crash")
def crash():
    os._exit(1)
@app.get("/do-nothing")
def do():
    return {
        "sorry bhai"
    }