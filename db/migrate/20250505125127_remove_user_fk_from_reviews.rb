# frozen_string_literal: true

class RemoveUserFkFromReviews < ActiveRecord::Migration[7.1]
  def change
    remove_column :reviews, :user_id, :bigint
  end
end
