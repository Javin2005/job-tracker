from contextlib import asynccontextmanager

from fastapi import FastAPI

from core.db import pool


@asynccontextmanager
async def lifespan(app: FastAPI):
    pool.open()
    yield
    pool.close()


app = FastAPI(title="job-tracker", lifespan=lifespan)


@app.get("/health")
def health():
    with pool.connection() as conn:
        conn.execute("select 1")
    return {"status": "ok"}
