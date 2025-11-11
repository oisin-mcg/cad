class CreateWorkouts < ActiveRecord::Migration[8.1]
  def change
    create_table :workouts do |t|
      t.string :name
      t.integer :duration
      t.integer :calories
      t.date :date

      t.timestamps
    end
  end
end
