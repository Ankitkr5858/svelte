/*
  # Create tasks table for demo

  1. New Tables
    - `tasks`
      - `id` (uuid, primary key) - Unique identifier for each task
      - `title` (text) - The task description
      - `completed` (boolean) - Whether the task is completed
      - `created_at` (timestamptz) - When the task was created

  2. Security
    - Enable RLS on `tasks` table
    - Add policy for anyone to read all tasks (demo purposes)
    - Add policy for anyone to insert tasks (demo purposes)
    - Add policy for anyone to update tasks (demo purposes)
    - Add policy for anyone to delete tasks (demo purposes)

  3. Notes
    - This is a simple demo schema to demonstrate SvelteKit + Supabase integration
    - In production, you would want more restrictive RLS policies tied to authenticated users
*/

CREATE TABLE IF NOT EXISTS tasks (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title text NOT NULL,
  completed boolean DEFAULT false,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE tasks ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read tasks"
  ON tasks
  FOR SELECT
  TO anon, authenticated
  USING (true);

CREATE POLICY "Anyone can insert tasks"
  ON tasks
  FOR INSERT
  TO anon, authenticated
  WITH CHECK (true);

CREATE POLICY "Anyone can update tasks"
  ON tasks
  FOR UPDATE
  TO anon, authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Anyone can delete tasks"
  ON tasks
  FOR DELETE
  TO anon, authenticated
  USING (true);
