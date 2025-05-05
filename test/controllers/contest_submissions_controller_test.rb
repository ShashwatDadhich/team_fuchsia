# frozen_string_literal: true

require 'test_helper'

class ContestSubmissionsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  test 'should get index' do
    admin = users(:zero)
    sign_in admin
    contest = contests(:one)
    submissions_count = contest.contest_submissions.count
    get contest_submissions_url(contest)
    assert_response :success
    assert_select 'div.contest-sub-card', submissions_count
  end

  test 'should not get index if lack permissions' do
    user = users(:one)
    sign_in user
    contest = contests(:two)
    get contest_submissions_url(contest)
    assert_response :redirect
    assert_redirected_to contests_url
    assert_not_nil flash[:error]
  end

  test 'should get show' do
    user = users(:one)
    sign_in user
    contest = contests(:one)
    submission = user.user_profile.contest_submissions.find_by(contest: contest)
    get contest_submission_url(contest)
    assert_response :success
    assert_select 'h3', text: submission.caption
  end

  test 'should get new' do
    user = users(:one)
    sign_in user
    contest = contests(:two)

    get new_contest_submission_url(contest)
    assert_response :success
    assert_select 'h1', text: "New Submission for #{contest.title}"
  end

  test 'should not get new if contest is closed' do
    user = users(:one)
    sign_in user
    contest = contests(:zero)

    get new_contest_submission_url(contest)
    assert_redirected_to contest_url(contest)
    assert_not_nil flash[:error]
  end

  test 'should not get new if already made submission' do
    user = users(:one)
    sign_in user
    contest = contests(:one)

    get new_contest_submission_url(contest)
    assert_redirected_to edit_contest_submission_url(contest)
    assert_not_nil flash[:error]
  end

  test 'should get edit' do
    user = users(:one)
    sign_in user
    contest = contests(:one)

    get edit_contest_submission_url(contest)
    assert_response :success
    assert_select 'h1', text: "Edit Submission for #{contest.title}"
  end

  test 'should not get edit if contest is closed' do
    user = users(:one)
    sign_in user
    contest = contests(:zero)

    get edit_contest_submission_url(contest)
    assert_redirected_to contest_url(contest)
    assert_not_nil flash[:error]
  end
end
