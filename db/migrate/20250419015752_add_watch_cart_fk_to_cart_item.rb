# frozen_string_literal: true

class AddWatchCartFkToCartItem < ActiveRecord::Migration[7.1]
  def change
    add_reference :cart_items, :watch, foreign_key: true
    add_reference :cart_items, :cart, foreign_key: true
  end
end
