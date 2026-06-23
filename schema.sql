-- Supabase Schema for ST Revenue Intelligence System

-- 1. users
CREATE TABLE IF NOT EXISTS public.users (
  id text PRIMARY KEY,
  name text NOT NULL,
  email text UNIQUE NOT NULL,
  password_hash text NOT NULL,
  role text NOT NULL,
  created_at timestamptz DEFAULT now()
);

-- 2. offices
CREATE TABLE IF NOT EXISTS public.offices (
  id text PRIMARY KEY,
  name text NOT NULL,
  type text NOT NULL,
  location text,
  contact_name text,
  contact_email text,
  contact_phone text,
  created_at timestamptz DEFAULT now()
);

-- 3. transactions
CREATE TABLE IF NOT EXISTS public.transactions (
  id text PRIMARY KEY,
  office_id text NOT NULL,
  type text NOT NULL,
  category text NOT NULL,
  description text,
  amount numeric NOT NULL,
  date text NOT NULL,
  created_by text NOT NULL,
  created_at timestamptz DEFAULT now()
);

-- 4. tasks
CREATE TABLE IF NOT EXISTS public.tasks (
  id text PRIMARY KEY,
  office_id text NOT NULL,
  title text NOT NULL,
  description text,
  status text NOT NULL,
  priority text NOT NULL,
  assignee text,
  assignee_user_id text,
  deadline text NOT NULL,
  created_by text NOT NULL,
  completed_at text,
  created_at timestamptz DEFAULT now()
);

-- 5. payments
CREATE TABLE IF NOT EXISTS public.payments (
  id text PRIMARY KEY,
  office_id text NOT NULL,
  title text NOT NULL,
  description text,
  amount numeric NOT NULL,
  due_date text NOT NULL,
  status text NOT NULL,
  paid_amount numeric NOT NULL DEFAULT 0,
  paid_at text,
  created_by text NOT NULL,
  created_at timestamptz DEFAULT now()
);

-- 6. daily_works
CREATE TABLE IF NOT EXISTS public.daily_works (
  id text PRIMARY KEY,
  user_id text NOT NULL,
  user_name text NOT NULL,
  office_id text NOT NULL,
  title text NOT NULL,
  description text,
  date text NOT NULL,
  hours_spent numeric NOT NULL,
  status text NOT NULL,
  task_id text,
  created_at timestamptz DEFAULT now()
);

-- 7. notifications
CREATE TABLE IF NOT EXISTS public.notifications (
  id text PRIMARY KEY,
  office_id text,
  category text NOT NULL,
  title text NOT NULL,
  message text NOT NULL,
  read boolean NOT NULL DEFAULT false,
  created_at timestamptz DEFAULT now()
);
