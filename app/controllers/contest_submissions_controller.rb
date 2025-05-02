# frozen_string_literal: true

class ContestSubmissionsController < ApplicationController
  before_action :authenticate_user!
  def show
    @contest = Contest.find(params[:id])
    @user_profile = current_user.user_profile
    @contest_submission = @contest.contest_submissions.find_by(user_profile_id: @user_profile.id)
    render :show
  end

  def new
    @contest = Contest.find(params[:id])
    @user_profile = current_user.user_profile
    if @user_profile.orders.empty?
      flash[:error] = 'You must make at least one order before you can participate in a contest'
      redirect_to contest_url(@contest)
    else
      @contest_submission = ContestSubmission.new
      @contest_submission.contest = @contest
      @contest_submission.user_profile = @user_profile
      render :new
    end
  end

  def create
    @contest = Contest.find(params[:id])
    @user_profile = current_user.user_profile
    @contest_submission = @user_profile.contest_submissions.build(params.require(:contest_submission).permit(:caption,
                                                                                                             :figure_image))
    @contest_submission.contest = @contest
    if @contest_submission.figure_image.attached? && @contest_submission.save
      flash[:success] = 'Successfully submitted contest entry!'
      redirect_to contest_submission_url(@contest)
    else
      flash.now[:error] = 'Unable to submit entry'
      render :new, status: :unprocessable_entity
    end
  end
end
