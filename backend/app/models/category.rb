class Category < ApplicationRecord
  has_many :expenses, dependent: :destroy

  # Ensure category name is present and unique (case-insensitive)
  validates :name, presence: true, uniqueness: { case_sensitive: false }
end
