class DbController < ApplicationController
  def show
    conn = ActiveRecord::Base.connection

    conn.execute <<~SQL
      CREATE TABLE IF NOT EXISTS health_checks (
        id SERIAL PRIMARY KEY,
        message TEXT,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
      );
    SQL

    conn.execute <<~SQL
      INSERT INTO health_checks (message)
      VALUES ('Hello from PostgreSQL via Dokku');
    SQL

    result = conn.execute <<~SQL
      SELECT message FROM health_checks
      ORDER BY created_at DESC
      LIMIT 1;
    SQL

    render plain: "DB OK: #{result.first['message']}"
  rescue => e
    render plain: "DB ERROR: #{e.message}", status: 500
  end
end

