# frozen_string_literal: true

require 'test_helper'

class OrdersControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = users(:one)
    sign_in @user
  end

  test 'should get index' do
    get orders_url
    assert_response :success
    assert_select 'h1', text: 'My Orders'
  end

  test 'should show order' do
    order = orders(:one)
    get order_url(order)
    assert_response :success
    assert_select 'h1', text: 'Order Details'
  end
end
