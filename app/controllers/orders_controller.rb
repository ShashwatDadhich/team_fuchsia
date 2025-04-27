# frozen_string_literal: true

class OrdersController < ApplicationController
  before_action :authenticate_user!
  def index
    # order has user profile id which has user id
    @orders = Order.where(user_profile_id: current_user.user_profile.id).where(order_status: 'confirmed')
    @orders = @orders.order(created_at: :desc)
    @orders =

      # @orders = @orders.page(params[:page]).per(10)
      render 'index'
  end

  def show
    @order = Order.find(params[:id])
    @order_items = @order.order_items
    @shipping_address = @order.address

    render 'show'
  end
end
