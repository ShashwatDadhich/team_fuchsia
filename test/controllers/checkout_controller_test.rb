# frozen_string_literal: true

require 'test_helper'

class CheckoutControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test 'should get address page' do
    user = users(:one)
    sign_in user
    get checkout_address_path
    assert_response :success
    assert_select 'form'
  end

  test 'initialize cart' do
    user = users(:one)
    sign_in user
    get checkout_address_path
    assert_response :success
    assert_not_nil assigns(:cart)
  end

  test 'should set new address' do
    user = users(:one)
    sign_in user
    assert_difference('Address.count') do
      post checkout_address_path, params: {
        address_id: 'new',
        address:    {
          address_line1: '123 Test St',
          city:          'Test City',
          state:         'Test State',
          zip:           '12345',
          country:       'Test Country'
        }
      }
    end

    assert_redirected_to checkout_payment_path(Order.last.id)
  end

  test 'should reject invalid new address' do
    user = users(:one)
    sign_in user
    post checkout_address_path, params: {
      address_id: 'new',
      address:    {
        address_line1: '',
        city:          '',
        state:         '',
        zip:           '',
        country:       ''
      }
    }

    assert_redirected_to checkout_address_path
    assert_not_nil flash[:alert]
  end

  test 'should set existing address' do
    user = users(:one)
    sign_in user

    post checkout_address_path
    order = Order.last
    order_id = order.id

    post checkout_address_path, params: {
      address_id: addresses(:one).id,
      order_id:   order_id
    }
    assert_redirected_to checkout_payment_path(order_id)
    order.reload
    assert_equal addresses(:one).id, order.address_id
  end

  test 'should get payment page' do
    user = users(:one)
    sign_in user
    order = Order.last
    get checkout_payment_path(order)
    assert_response :success
    assert_select 'form'
  end

  test 'should process new payment' do
    user = users(:one)
    sign_in user
    user_profile = user.user_profile
    address = addresses(:one)
    order = Order.create!(user_profile: user_profile, address: address)

    assert_difference('PaymentInfo.count') do
      post checkout_payment_path(order), params: {
        order_id:   order.id,
        payment_id: 'new',
        payment:    {
          card_number:  '4111111111111111',
          card_type:    'Visa',
          cvv:          '123',
          expiry_month: '12',
          expiry_year:  '2024'
        }
      }
    end

    assert_redirected_to order_confirmation_path(order_id: order.id)
  end

  test 'should reject invalid new payment' do
    user = users(:one)
    sign_in user
    user_profile = user.user_profile
    address = addresses(:one)
    order = Order.create!(user_profile: user_profile, address: address)

    post checkout_payment_path(order.id), params: {
      order_id:   order.id,
      payment_id: 'new',
      payment:    {
        card_number:  '',
        card_type:    '',
        cvv:          '',
        expiry_month: '',
        expiry_year:  ''
      }
    }
    assert_redirected_to checkout_payment_path(order.id)
    assert_not_nil flash[:alert]
  end

  test 'should use existing payment' do
    user = users(:one)
    sign_in user
    user_profile = user.user_profile
    address = addresses(:one)
    order = Order.create!(user_profile: user_profile, address: address)

    assert_no_difference('PaymentInfo.count') do
      post checkout_payment_path(order), params: {
        order_id:   order.id,
        payment_id: payment_infos(:one).id
      }
    end

    assert_redirected_to order_confirmation_path(order_id: order.id)
  end

  test 'test order confirmation' do
    user = users(:one)
    sign_in user
    user_profile = user.user_profile
    address = addresses(:one)
    payment_info = payment_infos(:one)
    order = Order.create!(
      user_profile: user_profile,
      address:      address,
      payment_info: payment_info,
      order_status: 'pending'
    )
    get order_confirmation_path(order_id: order.id)
    assert_response :success
    # <h2 class="text-center mb-4" style="color:#28a745;">Order Placed Successfully!</h2>
    assert_select 'h2.text-center.mb-4', 'Order Placed Successfully!'
  end
end
