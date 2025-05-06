# frozen_string_literal: true

class ContestSubmissionsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin, except: %i[show edit new update create destroy]

  def index
    @contest = Contest.find(params[:id])
    @submissions = @contest.contest_submissions
    render :index
  end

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
    elsif @contest.end_date < DateTime.now
      flash[:error] = 'The Submission Deadline for this contest has already passed!'
      redirect_to contest_url(@contest)
    elsif !@contest_submission = ContestSubmission.find_by(contest_id: @contest.id, user_profile_id: @user_profile).nil?
      flash[:error] = 'You already have a submission for this contest!'
      redirect_to edit_contest_submission_url(@contest)
    else
      @contest_submission = ContestSubmission.new
      @contest_submission.contest = @contest
      @contest_submission.user_profile = @user_profile
      render :new
    end
  end

  def edit
    @contest = Contest.find(params[:id])
    @user_profile = current_user.user_profile
    @contest_submission = ContestSubmission.find_by(contest_id: @contest.id, user_profile_id: @user_profile)

    if @contest_submission.nil?
      flash[:error] = 'You must a submission first'
      redirect_to contest_url(@contest)
    elsif @contest.end_date < DateTime.now
      flash[:error] = 'The Submission Deadline for this contest has already passed!'
      redirect_to contest_submission_url(@contest)
    else
      render :edit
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

  def update
    @contest = Contest.find(params[:id])
    @user_profile = current_user.user_profile
    @contest_submission = ContestSubmission.find_by(contest_id: @contest.id, user_profile_id: @user_profile)
    updated_params = params.require(:contest_submission).permit(:caption, :figure_image)
    submission = ContestSubmission.create(updated_params)
    if submission.figure_image.attached? && @contest_submission.update(updated_params)
      flash[:success] = 'Successfully updated contest entry!'
      redirect_to contest_submission_url(@contest)
    else
      flash.now[:error] = 'Unable to update entry'
      render :edit, status: :unprocessable_entity

    end
  end

  def destroy
    @contest = Contest.find(params[:id])
    @user_profile = current_user.user_profile
    @contest_submission = ContestSubmission.find_by(contest_id: @contest.id, user_profile_id: @user_profile)
    @contest_submission.destroy
    flash[:success] = 'Contest Sumission successfully deleted'
    redirect_to contest_url(@contest)
  end

  def select_winner
    @contest = Contest.find(params[:id])
    if ContestSubmission.find_by(contest: @contest, is_winner: true).nil?
      @winning_submission = ContestSubmission.find(params[:contest_submission_id])
      @winning_submission.is_winner = true
      @submissions = @contest.contest_submissions
      begin
        @submissions.each do |sub|
          sub.is_winner = sub == @winning_submission
          sub.save
        end
        flash[:success] = 'Winner Successfully Chosen!'
        redirect_to contest_url(@contest)
      rescue StandardError => e
        flash.now[:error] = "Something went Wrong: #{e}"
        render :index
      end
    else
      flash[:error] = 'There is already a Winner for this contest!'
      redirect_to contest_url(@contest)
    end
  end

  def require_admin
    return unless current_user.nil? || !current_user.admin?

    flash[:error] = 'You do not have permission to do that.'
    redirect_to contests_url
  end
end
