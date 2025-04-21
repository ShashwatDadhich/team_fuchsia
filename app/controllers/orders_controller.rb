# frozen_string_literal: true

class OrdersController < ApplicationController
  before_action :authenticate_user!
  def index
    # @orders = Order.where(user_id: current_user.id)
    # create a dummy order for testing
    @orders = []
    @orders = @orders.order(created_at: :desc)

    # @orders = @orders.page(params[:page]).per(10)
    render 'index'
  end
end
