class DashboardsController < ApplicationController
  before_action :authenticate_user!

  def show
    month = Date.current.beginning_of_month
    @month = month
    @budget = current_user.budgets.find_by(month: month)
    month_records = current_user.records.where(played_date: month.all_month)
    @play_count = month_records.sum(:play_count)
    @record_count = month_records.count
    @spent = month_records.sum("price_per_play * play_count")
    @remaining = @budget.amount - @spent if @budget
    @usage_percent = (@spent * 100.0 / @budget.amount).round if @budget&.amount&.positive?

    @recent_records = current_user.records.includes(:series).order(played_date: :desc, id: :desc).limit(3)
  end
end
