# frozen_string_literal: true

class FavoritesController < ApplicationController
  before_action :authenticate_user!

  def index
    @favorites = current_user.user_profile.favorites
    render :index
  end

  def create
    @favorite = current_user.user_profile.favorites.new(watch_id: params[:watch_id])
    if @favorite.save
      redirect_to watches_path, notice: "#{@favorite.watch.name} added to your favorites!"
    else
      redirect_to watches_path, alert: 'Already added to favorites'
    end
  end

  def destroy
    favorite = current_user.user_profile.favorites.find(params[:id])
    favorite.destroy
    redirect_back fallback_location: favorites_path, notice: 'Removed from favorites.'
  end
end
