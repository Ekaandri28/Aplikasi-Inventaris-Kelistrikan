from fastapi import FastAPI
from app.views.item_views import item_router

app = FastAPI(
    title="Electrical Inventory API",
    description="FastAPI with MVVM pattern for Android Electrical Inventory",
    version="1.0.0"
)

# Register routers
app.include_router(item_router, prefix="/api/v1", tags=["Items"])


@app.get("/")
async def root():
    return {"message": "Welcome to FastAPI MVVM Electrical Inventory"}


@app.get("/health")
async def health_check():
    return {"status": "healthy"}
