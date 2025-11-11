class Workout < ApplicationRecord
  # ----- Validations -----
  validates :name,     presence: true, length: { maximum: 80 }
  validates :duration, presence: true,
                       numericality: { only_integer: true, greater_than: 0, less_than: 600 }
  validates :calories, presence: true,
                       numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than: 5000 }
  validates :date,     presence: true

  # ----- Scopes -----
  scope :on,        ->(d) { d.present? ? where(date: d) : all }
  scope :search,    ->(q) { q.present? ? where("name ILIKE ?", "%#{sanitize_sql_like(q)}%") : all }
  scope :from_date, ->(d) { d.present? ? where("date >= ?", d) : all }
  scope :to_date,   ->(d) { d.present? ? where("date <= ?", d) : all }
  scope :min_cals,  ->(n) { n.present? ? where("calories >= ?", n.to_i) : all }
end
