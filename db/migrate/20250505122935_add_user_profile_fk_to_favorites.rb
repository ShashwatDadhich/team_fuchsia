# frozen_string_literal: true

class AddUserProfileFkToFavorites < ActiveRecord::Migration[7.1]
  def change
    add_reference :favorites, :user_profile, foreign_key: true
  end
end
