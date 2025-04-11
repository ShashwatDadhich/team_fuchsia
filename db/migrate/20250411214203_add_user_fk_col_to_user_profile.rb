# frozen_string_literal: true

class AddUserFkColToUserProfile < ActiveRecord::Migration[7.1]
  def change
    add_reference :user_profiles, :user, foreign_key: true
  end
end
