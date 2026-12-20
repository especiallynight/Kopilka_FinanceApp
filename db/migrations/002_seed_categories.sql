INSERT INTO categories (name_category, type_category) VALUES
  ('Food', 'expense'),
  ('Cafe', 'expense'),
  ('Transport', 'expense'),
  ('Beauty', 'expense'),
  ('Home', 'expense'),
  ('Entertainment', 'expense'),
  ('Health', 'expense'),
  ('Gifts', 'expense'),
  ('Other', 'expense'),
  ('Salary', 'income'),
  ('Gifts', 'income'),
  ('Other', 'income')
ON CONFLICT (name_category, type_category) DO NOTHING;