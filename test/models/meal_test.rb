require "test_helper"

class MealTest < ActiveSupport::TestCase
  test "requires name and date" do
    m = Meal.new
    assert_not m.valid?
    assert_includes m.errors[:name], "can't be blank"
    assert_includes m.errors[:date], "can't be blank"
  end
end
