# frozen_string_literal: true

require 'test_helper'

class ContestsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  test 'should get index' do
    contests_size = contests.size
    get contests_url
    assert_response :success
    assert_select 'tr', contests_size + 1
  end

  test 'should get show' do
    contest = contests(:one)
    get contest_url(contest)
    assert_response :success
    assert_select 'h1', text: contest.title
  end

  test 'should get new' do
    admin = users(:zero)

    sign_in admin
    get new_contest_url

    assert_response :success
    assert_select 'h1', text: 'New Contest'
  end

  test 'should not get new if lack permissions' do
    user = users(:one)

    sign_in user
    get new_contest_url

    assert_response :redirect
    assert_redirected_to contests_url
    assert_not_nil flash[:error]
  end

  test 'should create contest' do
    admin = users(:zero)

    sign_in admin

    assert_difference('Contest.count', +1) do
      post contests_url, params: {
        contest: {
          title:       'new contest',
          description: 'new contest description',
          start_date:  '2025-05-05 00:00:00',
          end_date:    '2025-08-24 11:59:59'

        }
      }
    end

    assert_response :redirect
    assert_redirected_to contests_url
    assert_not_nil flash[:success]
  end

  test 'should not create invalid contest' do
    admin = users(:zero)

    sign_in admin

    assert_no_difference('Contest.count') do
      post contests_url, params: {
        contest: {
          title:       '',
          description: '',
          start_date:  '2001-04-11 00:00:00',
          end_date:    '1998-10-15 11:59:59'

        }
      }
    end

    assert_response :unprocessable_content
    assert_select 'h1', text: 'New Contest'
    assert_not_nil flash[:error]
  end

  test 'should get edit' do
    admin = users(:zero)
    contest = contests(:one)

    sign_in admin
    get edit_contest_url(contest)

    assert_response :success
    assert_select 'h1', text: 'Edit Contest'
  end

  test 'should not get edit if lack permissions' do
    user = users(:one)
    contest = contests(:one)

    sign_in user
    get edit_contest_url(contest)

    assert_response :redirect
    assert_redirected_to contests_url
    assert_not_nil flash[:error]
  end

  test 'should update contest' do
    admin = users(:zero)
    contest = contests(:one)
    sign_in admin

    assert_no_difference('Contest.count') do
      patch contest_url(contest), params: {
        contest: {
          title:       'edited contest',
          description: 'edited contest description',
          start_date:  '2025-05-06 00:00:00',
          end_date:    '2025-08-24 11:59:59'

        }
      }
    end
    assert_response :redirect
    assert_redirected_to contests_url
    assert_not_nil flash[:success]
  end

  test 'should not update invalid contest' do
    admin = users(:zero)
    contest = contests(:one)
    sign_in admin

    assert_no_difference('Contest.count') do
      patch contest_url(contest), params: {
        contest: {
          title:       '',
          description: '',
          start_date:  '2001-04-11 00:00:00',
          end_date:    '1998-10-15 11:59:59'

        }
      }
    end

    assert_response :unprocessable_content
    assert_select 'h1', text: 'Edit Contest'
    assert_not_nil flash[:error]
  end
end
