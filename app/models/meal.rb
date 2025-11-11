class Meal < ApplicationRecord
  # ----- Validations -----
  validates :name,     presence: true, length: { maximum: 80 }
  validates :calories, presence: true,
                       numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than: 5000 }
  validates :date,     presence: true

  # Macros are optional; validate if present
  validates :protein,  numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than: 500 }, allow_nil: true
  validates :carbs,    numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than: 1000 }, allow_nil: true
  validates :fat,      numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than: 500 }, allow_nil: true

  # ----- Scopes -----
  scope :on,        ->(d) { d.present? ? where(date: d) : all }
  scope :search,    ->(q) { q.present? ? where("name ILIKE ?", "%#{sanitize_sql_like(q)}%") : all }
  scope :from_date, ->(d) { d.present? ? where("date >= ?", d) : all }
  scope :to_date,   ->(d) { d.present? ? where("date <= ?", d) : all }
  scope :min_cals,  ->(n) { n.present? ? where("calories >= ?", n.to_i) : all }
end
