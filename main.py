"""
Cyber Play Cloud — FastAPI entry point
Run with: uvicorn main:app --host 0.0.0.0 --port 8000 --reload
"""

import os
from contextlib import asynccontextmanager

from dotenv import load_dotenv
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.staticfiles import StaticFiles

from database.db import init_db
from routers import auth, billing, provision

# Load .env if present (YC_TOKEN, YC_CLOUD_ID, etc.)
load_dotenv()


@asynccontextmanager
async def lifespan(app: FastAPI):
    """Startup / shutdown lifecycle hook."""
    await init_db()
    yield
    # Nothing to clean up on shutdown


app = FastAPI(
    title="Cyber Play Cloud API",
    version="1.0.0",
    description=(
        "## Автоматизация развёртывания облачной инфраструктуры\n\n"
        "API для автоматического создания игровых виртуальных машин в Yandex Cloud "
        "с помощью Terraform. Поддерживает пресеты: **CS2**, **GTA V**, **Minecraft**.\n\n"
        "### Как это работает:\n"
        "1. Клиент отправляет `POST /api/provision` с названием игры\n"
        "2. Terraform создаёт VM в Yandex Cloud (~5-10 минут)\n"
        "3. Клиент получает IP-адрес и данные для RDP-подключения\n"
        "4. После сеанса — `DELETE /api/deprovision/{session_id}` удаляет VM"
    ),
    lifespan=lifespan,
)

# ── CORS — allow the frontend (served from any origin in dev) ─────────────────
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# ── Routers ───────────────────────────────────────────────────────────────────
app.include_router(auth.router, prefix="/api")
app.include_router(billing.router, prefix="/api")
app.include_router(provision.router, prefix="/api", tags=["Управление VM"])


# ── Health-check ──────────────────────────────────────────────────────────────
@app.get("/health", tags=["Служебные"])
async def health():
    return {"status": "ok", "service": "cyberplaycloud-api"}


# ── Serve the frontend if it exists next to the backend ───────────────────────
_frontend_path = os.path.join(os.path.dirname(__file__), "..", "frontend")
if os.path.isdir(_frontend_path):
    app.mount("/", StaticFiles(directory=_frontend_path, html=True), name="frontend")
