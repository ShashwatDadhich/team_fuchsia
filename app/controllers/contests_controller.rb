# frozen_string_literal: true

class ContestsController < ApplicationController
  before_action :authenticate_user!, except: %i[index show]
  before_action :require_admin, except: %i[index show]
  def index
    @contests = Contest.order(:end_date, :start_date)
    render :index
  end

  def show
    @contest = Contest.find(params[:id])
    render :show
  end

  def new
    @contest = Contest.new
    render :new
  end

  def edit
    @contest = Contest.find(params[:id])
    render :edit
  end

  def create
    @contest = Contest.create(params.require(:contest).permit(:title, :description, :start_date, :end_date))
    if @contest.save
      flash[:success] = 'New contest successfully created!'
      redirect_to contests_url
    else
      flash.now[:error] = 'Unable to create contest'
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @contest = Contest.find(params[:id])
    if @contest.update(params.require(:contest).permit(:title, :description, :start_date, :end_date))
      flash[:success] = 'Contest successfully updated!'
      redirect_to contests_url
    else
      flash.now[:error] = 'Unable to update contest'
      render :edit, status: :unprocessable_entity
    end
  end

  def require_admin
    return unless current_user.nil? || !current_user.admin?

    flash[:error] = 'You do not have permission to do that.'
    redirect_to contests_url
  end
end
