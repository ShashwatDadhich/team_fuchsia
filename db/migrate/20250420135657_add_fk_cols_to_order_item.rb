# frozen_string_literal: true

class AddFkColsToOrderItem < ActiveRecord::Migration[7.1]
  def change
    # add user profile id to order record
    add_reference :orders, :user_profile, foreign_key: true
    # add payment id to order record
    add_reference :orders, :payment_info, foreign_key: true
    add_reference :orders, :address, foreign_key: true
  end
end
