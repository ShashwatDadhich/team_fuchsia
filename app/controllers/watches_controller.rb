# frozen_string_literal: true

class WatchesController < ApplicationController
  # before_action :authenticate_user!, except: %i[index show]
  # before_action :require_permission, except: %i[index show]

  def index
    redirect_to new_watch_url
  end

  def show
    redirect_to edit_watch_url
  end

  def new
    @watch = Watch.new
    render :new
  end

  def edit
    @watch = Watch.find(params[:id])
    render :edit
  end

  def create
    @watch = Watch.new(params.require(:watch).permit(:name, :description, :color, :price, :inventory_quantity, :display,
                                                     :movement, :strap_type, :illuminated, :logo_featured))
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
                                                   :movement, :strap_type, :illuminated, :logo_featured))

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
end
