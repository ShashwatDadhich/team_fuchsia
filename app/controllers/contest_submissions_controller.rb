# frozen_string_literal: true

class ContestSubmissionsController < ApplicationController
  before_action :authenticate_user!
  def show
    @contest = Contest.find(params[:id])
    @user_profile = current_user.user_profile
    @contest_submission = @contest.contest_submissions.find_by(user_profile_id: @user_profile.id)
    render :show
  end
end
