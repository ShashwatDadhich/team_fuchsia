# frozen_string_literal: true

# == Schema Information
#
# Table name: cart_items
#
#  id         :bigint           not null, primary key
#  quantity   :integer
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  cart_id    :bigint
#  watch_id   :bigint
#
# Indexes
#
#  index_cart_items_on_cart_id   (cart_id)
#  index_cart_items_on_watch_id  (watch_id)
#
# Foreign Keys
#
#  fk_rails_...  (cart_id => carts.id)
#  fk_rails_...  (watch_id => watches.id)
#
class CartItem < ApplicationRecord
  belongs_to(
    :cart,
    class_name:  'Cart',
    foreign_key: 'cart_id',
    inverse_of:  :cart_items
  )

  belongs_to(
    :watch,
    class_name:  'Watch',
    foreign_key: 'watch_id',
    inverse_of:  :cart_items
  )

  validates :quantity, numericality: { greater_than_or_equal_to: 1 }
end
