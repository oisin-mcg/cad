json.extract! workout, :id, :name, :duration, :calories, :date, :created_at, :updated_at
json.url workout_url(workout, format: :json)
