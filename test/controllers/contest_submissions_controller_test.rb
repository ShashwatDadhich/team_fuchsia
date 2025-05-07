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
  test 'should not get new if no orders' do
    user = users(:three)
    sign_in user
    contest = contests(:one)

    get new_contest_submission_url(contest)
    assert_redirected_to contest_url(contest)
    assert_not_nil flash[:error]
  end

  test 'should create contest submission' do
    user = users(:one)
    contest = contests(:three)
    sign_in user
    assert_difference('ContestSubmission.count', +1) do
      post contest_submission_url(contest), params: {
        contest_submission: {
          caption:      'Caption!',
          figure_image: file_fixture_upload('luffy-cosplay.jpg', 'image/jpg')
        }
      }
      assert_response :redirect
      assert_redirected_to contest_submission_url(contest)
      assert_not_nil flash[:success]
    end
  end

  test 'should not create invalid contest submission' do
    user = users(:one)
    contest = contests(:three)
    sign_in user
    assert_no_difference('ContestSubmission.count') do
      post contest_submission_url(contest), params: {
        contest_submission: {
          caption:      '',
          figure_image: file_fixture_upload('luffy-cosplay.jpg', 'image/jpg')
        }
      }
      assert_response :unprocessable_content
      assert_select 'h1', text: "New Submission for #{contest.title}"
      assert_not_nil flash[:error]
    end
  end
  test 'should get edit' do
    user = users(:one)
    sign_in user
    contest = contests(:one)

    get edit_contest_submission_url(contest)
    assert_response :success
    assert_select 'h1', text: "Edit Submission for #{contest.title}"
  end

  test 'should not get edit if no submission' do
    user = users(:two)
    sign_in user
    contest = contests(:three)

    get edit_contest_submission_url(contest)
    assert_redirected_to contest_url(contest)
    assert_not_nil flash[:error]
  end

  test 'should not get edit if contest is closed' do
    user = users(:two)
    sign_in user
    contest = contests(:zero)

    get edit_contest_submission_url(contest)
    assert_redirected_to contest_submission_url(contest)
    assert_not_nil flash[:error]
  end

  test 'should update contest submission' do
    user = users(:one)
    contest = contests(:one)
    sign_in user
    assert_no_difference('ContestSubmission.count') do
      patch contest_submission_url(contest), params: {
        contest_submission: {
          caption:      'Updated Caption!',
          figure_image: file_fixture_upload('luffy-cosplay.jpg', 'image/jpg')
        }
      }
      assert_response :redirect
      assert_redirected_to contest_submission_url(contest)
      assert_not_nil flash[:success]
    end
  end

  test 'should not update invalid contest submission' do
    user = users(:one)
    contest = contests(:one)
    sign_in user
    assert_no_difference('ContestSubmission.count') do
      patch contest_submission_url(contest), params: {
        contest_submission: {
          caption:      '',
          figure_image: file_fixture_upload('luffy-cosplay.jpg', 'image/jpg')
        }
      }
      assert_response :unprocessable_content
      assert_select 'h1', text: "Edit Submission for #{contest.title}"
      assert_not_nil flash[:error]
    end
  end

  test 'should destroy contest submission' do
    user = users(:one)
    contest = contests(:one)

    sign_in user

    assert_difference('ContestSubmission.count', -1) do
      delete contest_submission_url(contest)
    end
    assert_response :redirect
    assert_redirected_to contest_url(contest)
    assert_not_nil flash[:success]
  end

  test 'should select winner' do
    admin = users(:zero)
    sign_in admin
    contest = contests(:one)
    chosen_submission = contest.contest_submissions[0]

    post winning_submission_url(contest), params: {
      id:                    contest.id,
      contest_submission_id: chosen_submission.id
    }
    assert_response :redirect
    assert_redirected_to contest_url(contest)
    assert_not_nil flash[:success]
  end

  test 'should not select winner if already winner' do
    admin = users(:zero)
    sign_in admin
    contest = contests(:zero)
    chosen_submission = contest_submissions(:zero)

    post winning_submission_url(contest), params: {
      id:                    contest.id,
      contest_submission_id: chosen_submission.id
    }
    assert_response :redirect
    assert_redirected_to contest_url(contest)
    assert_not_nil flash[:error]
  end
end
