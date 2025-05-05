# frozen_string_literal: true

class FavoritesController < ApplicationController
  before_action :authenticate_user!

  def index
    @favorites = current_user.user_profile.favorites
    render :index
  end

  def create
    watch = Watch.find(params[:watch_id])
    current_user.user_profile.favorites.find_or_create_by(watch: watch)
    redirect_back fallback_location: watches_path, notice: "#{watch.name} added to your favorites!"
  end

  def destroy
    favorite = current_user.user_profile.favorites.find(params[:id])
    favorite.destroy
    redirect_back fallback_location: favorites_path, notice: 'Removed from favorites.'
  end
end
