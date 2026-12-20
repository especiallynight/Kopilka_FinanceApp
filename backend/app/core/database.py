
import os

from dotenv import load_dotenv
from sqlalchemy import create_engine
from sqlalchemy.orm import declarative_base, sessionmaker

# Загружаем настройки из .env
load_dotenv()

# Получаем строку подключения
DATABASE_URL = os.getenv("DATABASE_URL")

# Создаём подключение к PostgreSQL
engine = create_engine(DATABASE_URL)

# Создаём фабрику сессий для работы с базой
SessionLocal = sessionmaker(
    autocommit=False,
    autoflush=False,
    bind=engine
)

# Базовый класс для будущих моделей таблиц
Base = declarative_base()
