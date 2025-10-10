# db/seeds.rb
require 'faker'
require "open-uri"

puts "Cleaning database..."
Movie.destroy_all
User.destroy_all

# Path to seed images
SEED_IMAGE_PATH = Rails.root.join("db/seed_images")

# ----------------------------
# Create a regular user
# ----------------------------
user = User.find_or_create_by!(email: "user@example.com") do |u|
  u.password = "password"
  u.password_confirmation = "password"
  u.role = :user
end

# Attach an avatar if available
user_avatar_path = SEED_IMAGE_PATH.join("user1.jpg")
if File.exist?(user_avatar_path) && !user.avatar.attached?
  user.avatar.attach(
    io: File.open(user_avatar_path),
    filename: "user1.jpg",
    content_type: "image/jpeg"
  )
end

# ----------------------------
# Create an admin user
# ----------------------------
admin = User.find_or_create_by!(email: "admin@example.com") do |u|
  u.password = "password"
  u.password_confirmation = "password"
  u.role = :admin
end

# Attach an avatar if available
admin_avatar_path = SEED_IMAGE_PATH.join("admin.jpg")
if File.exist?(admin_avatar_path) && !admin.avatar.attached?
  admin.avatar.attach(
    io: File.open(admin_avatar_path),
    filename: "admin.jpg",
    content_type: "image/jpeg"
  )
end

puts "Seeded users successfully with avatars."

# ----------------------------
# Create 50 movies
# ----------------------------
50.times do
  Movie.create!(
    title: Faker::Movie.unique.title,
    release_year: rand(1950..Time.now.year),
    director: "#{Faker::Name.first_name} #{Faker::Name.last_name}",
    genre: Faker::Book.genre,
    synopsis: Faker::Lorem.paragraph,
    poster_url: "https://picsum.photos/200/300?random=#{rand(1000)}"
    # user: user  # Optional: assign movies to a user
  )
end

puts "Done seeding #{Movie.count} movies!"
