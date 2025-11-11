class AddIndexesToWorkouts < ActiveRecord::Migration[7.1]
  def change
    add_index :workouts, :name
    add_index :workouts, :date
  end
end
