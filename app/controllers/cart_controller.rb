# frozen_string_literal: true

class CartController < ApplicationController
  before_action :authenticate_user!
  before_action :initialize_cart

  def show
    @cart_items = CartItem.where(cart_id: @cart.id)
  end

  def add
    Rails.logger.debug { "Adding watch #{params[:id]} to cart" }
    @watch = Watch.find(params[:item_id])

    @cart_item = @cart.cart_items.find_by(watch: @watch)

    if @cart_item
      @cart_item.quantity += 1
    else
      @cart_item = @cart.cart_items.build(watch: @watch, quantity: 1)
    end

    if @cart_item.save
      flash[:notice] = "#{@watch.name} added to cart successfully."
      redirect_back(fallback_location: watches_path)
    else
      flash[:alert] = "Couldn't add item to cart: #{@cart_item.errors.full_messages.join(', ')}"
      redirect_back(fallback_location: watches_path)
    end
  rescue ActiveRecord::RecordNotFound
    flash[:alert] = 'Watch not found'
    redirect_back(fallback_location: watches_path)
  end

  def update
    begin
      @cart_item = @cart.cart_items.find(params[:item_id])

      if @cart_item.update(cart_item_params)
        flash[:notice] = 'Cart updated successfully.'
      else
        flash[:alert] = "Error updating cart: #{@cart_item.errors.full_messages.join(', ')}"
      end
    rescue ActionController::ParameterMissing => e
      flash[:alert] = "Parameter error: #{e.message}"
    rescue ActiveRecord::RecordNotFound
      flash[:alert] = 'Item not found in cart'
    end

    redirect_to cart_path
  end

  def remove
    # check if the item exists in the cart
    @cart_item = @cart.cart_items.find(params[:item_id])
    if @cart_item
      @cart_item.destroy
      flash[:notice] = 'Item removed from cart successfully.'
    else
      flash[:alert] = 'Item not found in cart.'
    end
    redirect_to cart_path
  end

  private

  def initialize_cart
    @cart = current_user.user_profile.cart

    return unless @cart.nil?

    @cart = Cart.create!(user_profile: current_user.user_profile)
  end

  def cart_item_params
    params.require(:cart_item).permit(:quantity)
  end
end
