# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

require "faker"

COUNT = (ENV["N"] || 15).to_i   # allow: N=50 bin/rails db:seed

puts "Clearing old workouts…"
Workout.delete_all

def random_activity
  [
    "Push Day", "Pull Day", "Legs", "Full Body", "HIIT",
    "Jiu-Jitsu", "Posing Session", "Cardio", "Heavy RDLs",
    "Hack Squat Focus", "Chest + Tris", "Back + Bis", "Shoulders"
  ].sample
end

puts "Seeding #{COUNT} workouts…"
COUNT.times do
  Workout.create!(
    name:     [random_activity, Faker::Sports::Basketball.player].sample,
    duration: rand(20..110),                                     # minutes
    calories: rand(120..950),                                    # kcal
    date:     Faker::Date.between(from: 45.days.ago, to: Date.today)
  )
end

puts "Done. Workouts count: #{Workout.count}"