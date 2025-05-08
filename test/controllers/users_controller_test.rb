# frozen_string_literal: true

require 'test_helper'

class UsersControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  test 'should redirect to user_profile' do
    user = users(:one)
    sign_in user

    get user_to_profile_url
    assert_response :redirect
    assert_redirected_to profile_url
  end
end
