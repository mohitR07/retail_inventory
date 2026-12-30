class ReportsController < ApplicationController
  def index
    @from = params[:from].presence || (Date.current - 30).to_s
    @to = params[:to].presence || Date.current.to_s
    @sales = Sale.includes(:customer).where(sale_date: @from..@to).order(:sale_date)
  end
end
