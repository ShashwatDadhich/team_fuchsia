# frozen_string_literal: true

class WatchesController < ApplicationController
  before_action :authenticate_user!, except: %i[index show home]
  before_action :require_admin, except: %i[index show home]

  def index
    @q = Watch.ransack(params[:q])
    @q.sorts = 'name asc' if @q.sorts.empty? # default sort
    @watches = @q.result(distinct: true)
  end

  def home
    @watches = Watch.all
    @carousel_images = (1..8).map { |n| "carousel/#{n}.jpg" }
    @current_image_index = (params[:image_index] || 0).to_i % @carousel_images.length
    render :home
  end

  def show
    @watch = Watch.find(params[:id])
  end

  def new
    @watch = Watch.new
    render :new
  end

  def edit
    @watch = Watch.find(params[:id])
    render :edit
  end

  def edit_inventory
    @watch = Watch.find(params[:id])
    render :edit_inventory
  end

  def create
    @watch = Watch.new(params.require(:watch).permit(:name, :description, :color, :price, :inventory_quantity, :display,
                                                     :movement, :strap_type, :version_featured, :figure_image, :illuminated, :logo_featured))
    character_names = params.require(:watch).require(:characters)
    character = []
    character_names.each do |c|
      character.append(Character.find_by!(name: c)) if c != '' && !c.nil?
    end

    if @watch.save
      flash[:success] = 'New watch successfully created!'
      @watch.characters << character
      redirect_to watches_url
    else
      flash.now[:error] = 'Unable to create watch'
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @watch = Watch.find(params[:id])
    if @watch.update(params.require(:watch).permit(:name, :description, :color, :price, :inventory_quantity, :display,
                                                   :movement, :strap_type, :version_featured, :figure_image, :illuminated, :logo_featured))
      @watch.characters.clear
      character_names = params.require(:watch).require(:characters)
      character = []
      character_names.each do |c|
        character.append(Character.find_by!(name: c)) if c != '' && !c.nil? && !character.include?(c)
      end
      @watch.characters << character
      flash[:success] = 'Watch successfully Updated!'
      redirect_to watches_url
    else
      flash.now[:error] = 'Unable to update watch'
      render :edit, status: :unprocessable_entity
    end
  end

  def update_inventory
    @watch = Watch.find(params[:id])
    if @watch.update(params.require(:watch).permit(:inventory_quantity))
      flash[:success] = 'Watch successfully Updated!'
      redirect_to watch_url(@watch)
    else
      flash.now[:error] = 'Unable to update watch'
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @watch = Watch.find(params[:id])
    @watch.destroy
    flash[:success] = 'Watch successfully removed'
    redirect_to watches_url
  end

  def require_admin
    return unless current_user.nil? || !current_user.admin?

    flash[:error] = 'You do not have permission to do that.'
    redirect_to watches_url
  end
end
