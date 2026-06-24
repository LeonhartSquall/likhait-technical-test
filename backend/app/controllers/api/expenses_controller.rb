# API controller for managing expense records
# Handles CRUD operations for expenses with category associations
class Api::ExpensesController < ApplicationController
  # GET /api/expenses
  # Returns all expenses, optionally filtered by year and month
  # NOTE: Expenses are ordered by created_at DESC (not by expense date)
  # Query params: year (integer), month (integer)
  def index
    expenses = Expense.includes(:category).order(created_at: :desc)

    # Filter expenses by year and month if provided
    if params[:year].present? && params[:month].present?
      year = params[:year].to_i
      month = params[:month].to_i

      start_date = Date.new(year, month, 1)
      end_date = start_date.end_of_month

      expenses = expenses.where(created_at: start_date.beginning_of_day..end_date.end_of_day)
    end

    render json: expenses.map { |expense| format_expense(expense) }
  end

  # POST /api/expenses
  # Creates a new expense record
  # Required params: description, amount, category_id, date
  def create
    expense = Expense.new(expense_params)

    if expense.save
      render json: format_expense(expense), status: :created
    else
      render json: { errors: expense.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /api/expenses/:id
  # Updates an existing expense
  def update
    expense = Expense.find(params[:id])

    if expense.update(expense_params)
      render json: format_expense(expense)
    else
      render json: { errors: expense.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /api/expenses/:id
  # Deletes an expense record
  def destroy
    expense = Expense.find(params[:id])
    expense.destroy
    head :no_content
  end

  private

  # Strong parameters for expense creation/update
  # Permits: description, amount, category_id, date
  def expense_params
    params.require(:expense).permit(:description, :amount, :category_id, :date)
  end

  # Formats expense object for JSON response
  # Returns: Hash with expense details including category name
  def format_expense(expense)
    {
      id: expense.id,
      description: expense.description,
      amount: expense.amount.to_f,
      category: expense.category.name,
      date: expense.date.to_s,
      created_at: expense.created_at,
      updated_at: expense.updated_at
    }
  end
end
