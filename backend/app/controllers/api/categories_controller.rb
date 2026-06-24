# API controller for managing expense categories
# Provides read-only access to categories (create functionality added in FEATURE-001)
class Api::CategoriesController < ApplicationController
  # GET /api/categories
  # Returns all available expense categories, sorted alphabetically by name
  def index
    categories = Category.order(:name)
    render json: categories
  end
end
