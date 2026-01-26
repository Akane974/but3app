class DbController < ApplicationController
  def show
    # Écriture en base
    message = Message.create!(content: "Hello from PostgreSQL")

    # Lecture
    last_message = Message.last

    render plain: "DB OK: #{last_message.content}"
  rescue => e
    render plain: "DB ERROR: #{e.message}", status: 500
  end
end

