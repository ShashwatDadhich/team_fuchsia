# frozen_string_literal: true

class AddWatchFkColToOrderItem < ActiveRecord::Migration[7.1]
  def change
    add_reference :order_items, :watch, null: false, foreign_key: true
  end
end
