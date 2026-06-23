class Api::CategoriesController < ApplicationController
  def index
    # Retrieve all categories ordered alphabetically by name
    categories = Category.order(:name)
    render json: categories
  end

  def create
    # Create a new category with user-provided name
    category = Category.new(category_params)

    if category.save
      render json: category, status: :created
    else
      # Return validation errors if category creation fails
      render json: { errors: category.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def category_params
    # Only permit the name attribute for security
    params.require(:category).permit(:name)
  end
end
