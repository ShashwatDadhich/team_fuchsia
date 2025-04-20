# frozen_string_literal: true

class CheckoutController < ApplicationController
  before_action :authenticate_user!
  before_action :initialize_cart
  before_action :create_order_from_cart
  before_action :initialize_cart_items

  # renders the address selection page
  def address
    @addresses = current_user.user_profile.addresses
    @address = Address.new
    render 'address'
  end

  def set_address
    address_id = params[:address_id]

    if address_id == 'new'
      puts 'Creating a new address:', address_params.inspect
      # Create a new address
      @address = current_user.user_profile.addresses.build(address_params)

      if @address.save
        @order.update(address: @address)
        redirect_to checkout_payment_path(@order.id)
      else
        @addresses = current_user.user_profile.addresses
        flash.now[:alert] = "Error creating address: #{@address.errors.full_messages.join(', ')}"
        render 'address'
      end
    else
      # Use existing address
      address = current_user.user_profile.addresses.find_by(id: address_id)

      if address
        @order.update(address: address)
        redirect_to checkout_payment_path(@order.id)
      else
        @addresses = current_user.user_profile.addresses
        @address = Address.new
        flash.now[:alert] = 'Please select a valid address'
        render 'address'
      end
    end
  end

  private

  def initialize_cart
    @cart = current_user.user_profile.cart
    return if @cart

    flash[:alert] = 'Cart not found.'
    redirect_to cart_path
    nil
  end

  def create_order_from_cart
    # Create new order from cart items
    cart = current_user.user_profile.cart
    return redirect_to cart_path, alert: 'Your cart is empty' if cart.cart_items.empty?

    @order = Order.create(
      user_profile: current_user.user_profile,
      order_status: 'pending',
      total_amount: calculate_total(cart)
    )

    # Check if the order was saved successfully
    unless @order.persisted?
      Rails.logger.error("Failed to create order: #{@order.errors.full_messages}")
      return redirect_to cart_path, alert: 'There was a problem creating your order.'
    end

    # Transfer cart items to order items
    cart.cart_items.each do |cart_item|
      OrderItem.create(
        order:             @order,
        watch:             cart_item.watch,
        quantity:          cart_item.quantity,
        price_at_purchase: cart_item.watch.price
      )
    end
  end

  def calculate_total(cart)
    cart.cart_items.sum { |item| item.watch.price * item.quantity }
  end

  def initialize_cart_items
    @cart_items = @cart.cart_items.includes(:watch)
    @total_amount = @cart_items.sum { |item| item.watch.price * item.quantity }
  end

  def address_params
    params.require(:address).permit(:address_line1, :city, :state, :postal_code, :country)
  end
end
