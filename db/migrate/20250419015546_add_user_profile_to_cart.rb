# frozen_string_literal: true

class AddUserProfileToCart < ActiveRecord::Migration[7.1]
  def change
    add_reference :carts, :user_profile, foreign_key: true
  end
end
