# frozen_string_literal: true

class UsersController < ApplicationController
  before_action :authenticate_user!
  def to_profile
    @user = current_user
    redirect_to profile_url
  end
end
