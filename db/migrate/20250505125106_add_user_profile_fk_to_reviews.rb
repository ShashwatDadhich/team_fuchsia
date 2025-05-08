# frozen_string_literal: true

class AddUserProfileFkToReviews < ActiveRecord::Migration[7.1]
  def change
    add_reference :reviews, :user_profile, foreign_key: true
  end
end
