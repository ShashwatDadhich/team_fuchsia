# frozen_string_literal: true

class AddUserProfileFkColToAddress < ActiveRecord::Migration[7.1]
  def change
    add_reference :addresses, :user_profile, foreign_key: true
  end
end
