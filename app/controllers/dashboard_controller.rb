class DashboardController < ApplicationController
  def index
    day = params[:date]&.to_date || Date.today
    @date = day
    @workouts = Workout.on(day).order(:created_at)
    @meals    = Meal.on(day).order(:created_at)

    # Totals
    @totals = {
      workout_calories: @workouts.sum(:calories),
      meals_calories:   @meals.sum(:calories),
      protein:          @meals.sum(:protein),
      carbs:            @meals.sum(:carbs),
      fat:              @meals.sum(:fat)
    }
  end
end
