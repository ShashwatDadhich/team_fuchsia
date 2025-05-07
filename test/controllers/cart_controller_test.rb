# frozen_string_literal: true

require 'test_helper'

class CartControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = users(:one)
    @user_profile = user_profiles(:one)
    @cart = carts(:one)
    @watch = Watch.create!(
      name:               'Unique Test2 Watch',
      description:        'A unique watch for testing',
      price:              65.00,
      inventory_quantity: 1,
      strap_type:         'Metal',
      color:              'Black',
      display:            'Digital',
      illuminated:        false,
      logo_featured:      false,
      movement:           'Quartz',
      version_featured:   'Live-Action'
    )

    @cart_item = cart_items(:one)

    sign_in @user
  end

  test 'should get show' do
    get cart_path
    assert_response :success
    assert_select 'div', /cart/i
  end

  test 'should initialize cart if none exists' do
    # Destroy the user's cart to test initialization
    @user_profile.cart.destroy

    # Access the cart
    get cart_path

    # Should create a new cart
    assert_response :success
    assert_not_nil @user_profile.reload.cart
  end

  test 'should add new item to cart' do
    # Create a completely new watch that definitely isn't in the cart
    new_watch = Watch.create!(
      name:               'Unique Test Watch',
      description:        'A unique watch for testing',
      price:              100.00,
      inventory_quantity: 1,
      strap_type:         'Metal',
      color:              'Black',
      display:            'Digital',
      illuminated:        false,
      logo_featured:      false,
      movement:           'Quartz',
      version_featured:   'Live-Action'
    )

    assert_difference('CartItem.count', 1) do
      post add_to_cart_path(new_watch.id), params: { item_id: new_watch.id }
    end

    assert_redirected_to watches_path
    assert_not_nil flash[:notice]
  end

  test 'should handle cart item creation failure' do
    new_watch = Watch.create!(
      name:               'Unique Test Watch',
      description:        'A unique watch for testing',
      inventory_quantity: 1,
      strap_type:         'Metal',
      color:              'Black',
      display:            'Digital',
      illuminated:        false,
      logo_featured:      false,
      movement:           'Quartz',
      version_featured:   'Live-Action',
      price:              99.99
    )

    # Save the original method
    original_method = CartItem.instance_method(:save)

    begin
      # Define a new save method that always returns false
      CartItem.define_method(:save) do
        errors.add(:base, 'Test error message')
        false
      end

      post add_to_cart_path(new_watch.id), params: { item_id: new_watch.id }

      assert_redirected_to watches_path
      assert_not_nil flash[:alert]
      assert flash[:alert].include?("Couldn't add item to cart")
    ensure
      # Restore the original method
      CartItem.define_method(:save, original_method)
    end
  end

  test 'should increase quantity of existing item in cart' do
    assert_no_difference('CartItem.count') do
      post add_to_cart_path(@cart_item.watch_id), params: { item_id: @cart_item.watch_id }
    end

    assert_redirected_to watches_path
    assert_not_nil flash[:notice]
    assert_equal @cart_item.quantity + 1, @cart_item.reload.quantity
  end

  test 'should handle adding non-existent watch' do
    post add_to_cart_path(999), params: { item_id: 999 }

    assert_redirected_to watches_path
    assert_not_nil flash[:alert]
    assert flash[:alert].include?('Watch not found')
  end

  test 'should update cart item quantity' do
    patch update_cart_path(@cart_item.id), params: {
      item_id:   @cart_item.id,
      cart_item: { quantity: 3 }
    }

    assert_redirected_to cart_path
    assert_not_nil flash[:notice]
    assert_equal 3, @cart_item.reload.quantity
  end

  test 'should handle parameter missing error during update' do
    patch update_cart_path(@cart_item.id), params: {
      item_id: @cart_item.id
      # Missing cart_item parameter
    }

    assert_redirected_to cart_path
    assert_not_nil flash[:alert]
    assert flash[:alert].include?('Parameter error')
  end

  test 'should handle updating non-existent cart item' do
    patch update_cart_path(999), params: {
      item_id:   999,
      cart_item: { quantity: 3 }
    }

    assert_redirected_to cart_path
    assert_not_nil flash[:alert]
    assert flash[:alert].include?('Item not found')
  end

  test 'should handle cart item update validation errors' do
    # Assuming quantity validation in the model
    patch update_cart_path(@cart_item.id), params: {
      item_id:   @cart_item.id,
      cart_item: { quantity: -1 } # Invalid quantity
    }

    assert_redirected_to cart_path
    assert_not_nil flash[:alert]
    assert flash[:alert].include?('Error updating cart')
  end

  test 'should remove item from cart' do
    assert_difference('CartItem.count', -1) do
      delete remove_from_cart_path(@cart_item.id), params: { item_id: @cart_item.id }
    end

    assert_redirected_to cart_path
    assert_not_nil flash[:notice]
    assert flash[:notice].include?('removed from cart')
  end

  test 'should handle removing non-existent cart item' do
    delete remove_from_cart_path(999), params: { item_id: 999 }
    assert_response :not_found
  end
end
