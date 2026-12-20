# 🐷 Kopilka — Telegram mini-app для учёта финансов

Личные финансы прямо в Telegram: счета, операции, переводы между счетами
и отчёты по категориям. Проект на PostgreSQL + Telegram Mini App.

## Возможности
- Схема БД: счета, категории, операции, переводы
- Справочник категорий (EN)
- Бэкенд API + авторизация через Telegram initData
- Атомарное обновление баланса
- Мини-апп: экраны счетов / истории / отчётов
- Графики и деплой

## Стек
- **БД:** PostgreSQL 15+
- **Бэкенд:** Node.js / Python 
- **Фронт:** Telegram WebApp
- **Инфра:** Git / GitHub

## Структура проекта
Kopilka_FinanceApp/
├── db/migrations/
│   ├── 001_init.sql            
│   └── 002_seed_categories.sql 
├── backend/                    
├── miniapp/                    
├── .gitignore
├── .env.example
└── README.md

## База данных
Пять таблиц: `users`, `accounts`, `categories`, `transfers`, `transactions`.

Связи:
users 1─* accounts 1─* transactions *─1 categories
accounts 1─* transfers (from/to);  transfers 1─* transactions

## Быстрый старт
# 1. Клонировать
git clone https://github.com/especiallynight/Kopilka_FinanceApp.git
cd Kopilka_FinanceApp

# 2. Создать БД и применить миграции
createdb kopilka
psql -d kopilka -f db/migrations/001_init.sql
psql -d kopilka -f db/migrations/002_seed_categories.sql

# 3. Настроить окружение
cp .env.example .env   

# 4. Запустить бэкенд 

## Roadmap
1. Бэкенд: подключение к БД, первый эндпоинт, проверка initData.
2. Денежная логика: атомарный баланс, операции, переводы.
3. Мини-апп: UI экранов.
4. Отчёты, графики, деплой.
