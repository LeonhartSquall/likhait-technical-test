# Category model for organizing expenses
# Each category can have multiple expenses
# When a category is deleted, all associated expenses are also deleted (dependent: :destroy)
class Category < ApplicationRecord
  has_many :expenses, dependent: :destroy
end
