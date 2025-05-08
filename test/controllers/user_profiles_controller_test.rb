# frozen_string_literal: true

require 'test_helper'

class UserProfilesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  test 'should get profile (show)' do
    user = users(:one)
    sign_in user

    get profile_url
    assert_response :success
    assert_select 'h2', text: 'User Profile'
  end

  test 'should update profile' do
    user = users(:one)
    sign_in user

    patch profile_url, params: {
      user_profile: {
        first_name: 'Jimmy',
        last_name:  'Bob'
      }
    }
    assert_response :redirect
    assert_redirected_to profile_url
    assert_not_nil flash[:success]
  end

  test 'should not update invalid profile' do
    user = users(:one)
    sign_in user

    patch profile_url, params: {
      user_profile: {
        first_name: '',
        last_name:  'Bob'
      }
    }
    assert_response :unprocessable_content
    assert_not_nil flash[:error]
  end

  test 'should destroy profile' do
    user = users(:one)
    sign_in user

    assert_difference('UserProfile.count', -1) do
      delete profile_url
    end
    assert_response :redirect
    assert_redirected_to root_url
    assert_not_nil flash[:success]
  end

  test 'should get new address' do
    user = users(:one)
    sign_in user

    get new_address_url
    assert_response :success
    assert_select 'title', text: 'Add New Address'
  end

  test 'should create address' do
    user = users(:one)
    sign_in user
    assert_difference('Address.count', +1) do
      post create_address_url, params: {
        address: {
          address_line1: '498 Laxton Lane',
          city:          'Munford',
          state:         'TN',
          zip:           '38058',
          country:       'USA'
        }
      }
    end

    assert_response :redirect
    assert_redirected_to profile_url
    assert_not_nil flash[:success]
  end

  test 'should not create invalid address' do
    user = users(:one)
    sign_in user
    assert_no_difference('Address.count') do
      post create_address_url, params: {
        address: {
          address_line1: '',
          city:          '',
          state:         '',
          zip:           '',
          country:       ''
        }
      }
    end

    assert_response :unprocessable_content
    assert_select 'title', text: 'Add New Address'
    assert_not_nil flash[:error]
  end

  test 'should get edit address' do
    user = users(:one)
    sign_in user
    address = user.user_profile.addresses.first

    get edit_address_url(address)
    assert_response :success
    assert_select 'title', text: 'Edit Address'
  end

  test 'should update address' do
    user = users(:one)
    sign_in user
    address = user.user_profile.addresses.first

    assert_no_difference('Address.count') do
      patch update_address_url(address), params: {
        address: {
          address_line1: '498 Laxton Lane',
          city:          'Munford',
          state:         'TN',
          zip:           '38058',
          country:       'USA'
        }
      }
    end
    assert_response :redirect
    assert_redirected_to profile_url
    assert_not_nil flash[:success]
  end

  test 'should not update invalid address' do
    user = users(:one)
    sign_in user
    address = user.user_profile.addresses.first

    assert_no_difference('Address.count') do
      patch update_address_url(address), params: {
        address: {
          address_line1: '',
          city:          '',
          state:         '',
          zip:           '',
          country:       ''
        }
      }
    end
    assert_response :unprocessable_content
    assert_select 'title', text: 'Edit Address'
    assert_not_nil flash[:error]
  end

  test 'should destroy address' do
    user = users(:one)
    sign_in user
    address = user.user_profile.addresses.first
    assert_difference('Address.count', -1) do
      delete destroy_address_url(address)
    end
    assert_response :redirect
    assert_redirected_to profile_url
    assert_not_nil flash[:success]
  end

  test 'should destroy payment method' do
    user = users(:one)
    sign_in user
    payment = user.user_profile.payment_infos.first
    assert_difference('PaymentInfo.count', -1) do
      delete destroy_payment_method_url(payment)
    end
    assert_response :redirect
    assert_redirected_to profile_url
    assert_not_nil flash[:success]
  end
end
