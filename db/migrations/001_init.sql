-- ===== ТИПЫ =====
CREATE TYPE account_type     AS ENUM ('cash', 'card', 'bank');
CREATE TYPE category_type    AS ENUM ('income', 'expense');
CREATE TYPE transaction_type AS ENUM ('income', 'expense', 'transfer');

-- ===== ПОЛЬЗОВАТЕЛИ =====
CREATE TABLE users (
  user_id     INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  username    VARCHAR(255),
  telegram_id BIGINT NOT NULL UNIQUE,
  created_at  TIMESTAMP NOT NULL DEFAULT now()
);

-- ===== СЧЕТА =====
CREATE TABLE accounts (
  account_id   INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  user_id      INT NOT NULL REFERENCES users (user_id),
  name         VARCHAR(150) NOT NULL,
  currency     VARCHAR(3) NOT NULL DEFAULT 'RUB',
  balance      NUMERIC(12,2) NOT NULL DEFAULT 0,
  type_payment account_type NOT NULL
);

-- ===== КАТЕГОРИИ =====
CREATE TABLE categories (
  category_id   INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name_category VARCHAR(150) NOT NULL,
  type_category category_type NOT NULL,
  UNIQUE (name_category, type_category)
);

-- ===== ПЕРЕВОДЫ =====
CREATE TABLE transfers (
  transfer_id     INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  from_account_id INT NOT NULL REFERENCES accounts (account_id),
  to_account_id   INT NOT NULL REFERENCES accounts (account_id),
  amount          NUMERIC(12,2) NOT NULL CHECK (amount > 0),
  created_at      TIMESTAMP NOT NULL DEFAULT now(),
  CHECK (from_account_id <> to_account_id)
);

CREATE TABLE transactions (
  transaction_id   INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  account_id       INT NOT NULL REFERENCES accounts (account_id),
  category_id      INT REFERENCES categories (category_id),
  transfer_id      INT REFERENCES transfers (transfer_id),
  amount           NUMERIC(12,2) NOT NULL CHECK (amount > 0),
  transaction_type transaction_type NOT NULL,
  created_at       TIMESTAMP NOT NULL DEFAULT now()
);

-- ===== ИНДЕКСЫ =====
CREATE INDEX idx_accounts_user      ON accounts (user_id);
CREATE INDEX idx_tx_account_created ON transactions (account_id, created_at);
CREATE INDEX idx_tx_category        ON transactions (category_id);