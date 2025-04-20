# frozen_string_literal: true

class CartController < ApplicationController
  before_action :authenticate_user!
  before_action :initialize_cart

  def show
    # Display the cart and its items, fetch from cart_items
    @cart_items = CartItem.where(cart_id: @cart.id)
  end

  def add
    # Add an item to the cart
    @cart_item = CartItem.new(cart_id: @cart.id, item_id: params[:item_id])

    if @cart_item.save
      flash[:notice] = 'Item added to cart successfully.'
      redirect_to cart_path
    else
      flash[:alert] = 'Failed to add item to cart.'
      redirect_back(fallback_location: root_path)
    end
  end

  private

  def initialize_cart
    @cart = current_user.user_profile.cart

    return unless @cart.nil?

    @cart = Cart.create!(user_profile: current_user.user_profile)
  end
end
