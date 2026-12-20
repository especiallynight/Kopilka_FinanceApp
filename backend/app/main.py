from fastapi import FastAPI

app = FastAPI(
    title="Finance App API",
    description="Backend for finance Telegram Mini App",
    version="1.0.0"
)


@app.get("/")
def root():
    return {"message": "Finance App API is running!"}