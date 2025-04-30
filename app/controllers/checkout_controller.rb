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
      @address = current_user.user_profile.addresses.build(address_params)

      # Server-side validation for blank fields
      required_fields = %w[address_line1 city state zip country]
      missing_fields = required_fields.select { |f| @address.send(f).blank? }

      if !missing_fields.empty?
        @addresses = current_user.user_profile.addresses
        flash[:alert] = 'Please fill in all address fields.'
        logger.error "Missing address fields: #{missing_fields.join(', ')}"
        redirect_to checkout_address_path
      elsif @address.save
        @order.update(address: @address)
        redirect_to checkout_payment_path(@order.id)
      else
        @addresses = current_user.user_profile.addresses
        flash[:alert] = "Error creating address: #{@address.errors.full_messages.join(', ')}"
        redirect_to checkout_address_path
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
        flash[:alert] = 'Please select a valid address'
        redirect_to checkout_address_path
      end
    end
  end

  def payment
    @order = Order.find(params[:order_id])
    @existing_payments = current_user.user_profile.payment_infos
    @payment = PaymentInfo.new
    @total_amount = @order.total_amount
    render 'payment'
  end

  def process_payment
    Rails.logger.info "Processing payment with params: #{params.inspect}"
    @order = Order.find(params[:order_id])

    if params[:payment_id] == 'new'

      # Server-side validation for blank fields
      required_fields = %w[card_number card_type cvv expiry_month expiry_year]
      missing_fields = required_fields.select { |f| params[:payment][f].blank? }

      if missing_fields.any?
        flash[:alert] = "Please fill in all payment fields: #{missing_fields.join(', ')}"
        @existing_payments = current_user.user_profile.payment_infos
        @total_amount = @order.total_amount
        redirect_to checkout_payment_path(@order.id)
      else
        # Build new payment info from form
        expiry_month = params[:payment][:expiry_month]
        expiry_year = params[:payment][:expiry_year]
        expiry_date = begin
          Date.new(expiry_year.to_i, expiry_month.to_i, 1)
        rescue StandardError
          nil
        end

        @payment = PaymentInfo.new(
          card_number:     params[:payment][:card_number],
          card_type:       params[:payment][:card_type],
          cvv:             params[:payment][:cvv],
          expiry_date:     expiry_date,
          user_profile_id: current_user.user_profile.id
        )

        if @payment.save
          @order.update(payment_info: @payment)
          redirect_to order_confirmation_path(order_id: @order.id)
        else
          @existing_payments = current_user.user_profile.payment_infos
          @total_amount = @order.total_amount
          flash[:alert] = "Error processing payment: #{@payment.errors.full_messages.join(', ')}"
          redirect_to checkout_payment_path(@order.id)
        end
      end

    else
      # Use existing payment method
      @payment = current_user.user_profile.payment_infos.find_by(id: params[:payment_id])
      if @payment
        @order.update(payment_info: @payment)
        redirect_to order_confirmation_path(order_id: @order.id)
      else
        @existing_payments = current_user.user_profile.payment_infos
        @total_amount = @order.total_amount
        flash.now[:alert] = 'Invalid payment method selected.'
        render 'payment'
      end
    end
  end

  def confirm_order
    @order = Order.find(params[:order_id])
    @order.order_status = 'confirmed'
    @order.save
    @order_items = @order.order_items.includes(:watch)
    @total_amount = @order.total_amount
    @shipping_address = @order.address
    # clear the cart after order confirmation
    @cart = current_user.user_profile.cart
    @cart.cart_items.destroy_all if @cart
    @cart.reload if @cart
    @cart.destroy if @cart && @cart.cart_items.empty?
    render 'confirmation'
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
    # add 10% tax to the total amount and round it to 2 decimal places
    (cart.cart_items.sum { |item| item.watch.price * item.quantity } * 1.1).round(2)
  end

  def initialize_cart_items
    @cart_items = @cart.cart_items.includes(:watch)
    @total_amount = @cart_items.sum { |item| item.watch.price * item.quantity }
  end

  def address_params
    params.require(:address).permit(:address_line1, :city, :state, :zip, :country)
  end

  def payment_info_params
    params.require(:payment_info).permit(:card_number, :card_type, :cvv, :expiry_date).tap do |whitelisted|
      whitelisted[:user_profile_id] = current_user.user_profile.id
    end
  end
end
