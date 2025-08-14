# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
AdminUser.create!(email: 'admin@example.com', password: 'password', password_confirmation: 'password') if Rails.env.development?

required_envs = %w[ADMIN_EMAIL ADMIN_PASSWORD]
missing = required_envs.select { |k| ENV[k].to_s.strip.empty? }

if missing.any?
  puts "⚠️  Saltando creación de AdminUser. Faltan ENV: #{missing.join(', ')}"
else
  email = ENV['ADMIN_EMAIL'].strip
  password = ENV['ADMIN_PASSWORD']

  if defined?(AdminUser)
    admin = AdminUser.find_or_initialize_by(email: email)
    if admin.new_record?
      admin.password = password
      admin.password_confirmation = password
      admin.save!
      puts "✅ AdminUser creado: #{email}"
    else
      # Opcional: forzar actualización de password si cambiaste la ENV
      if password.present?
        admin.update!(password: password, password_confirmation: password)
        puts "ℹ️  AdminUser ya existía. Password actualizado para: #{email}"
      else
        puts "ℹ️  AdminUser ya existía. Password NO actualizado (vacío)."
      end
    end
  else
    puts "❌ No existe el modelo AdminUser. ¿Instalaste ActiveAdmin?"
  end
end