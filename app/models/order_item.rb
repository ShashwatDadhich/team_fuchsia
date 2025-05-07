# frozen_string_literal: true

# == Schema Information
#
# Table name: order_items
#
#  id                :bigint           not null, primary key
#  price             :decimal(, )
#  price_at_purchase :decimal(, )
#  quantity          :integer
#  created_at        :datetime         not null
#  updated_at        :datetime         not null
#  order_id          :bigint           not null
#  watch_id          :bigint           not null
#
# Indexes
#
#  index_order_items_on_order_id  (order_id)
#  index_order_items_on_watch_id  (watch_id)
#
# Foreign Keys
#
#  fk_rails_...  (order_id => orders.id)
#  fk_rails_...  (watch_id => watches.id)
#
class OrderItem < ApplicationRecord
  belongs_to(
    :order,
    class_name:  'Order',
    foreign_key: 'order_id',
    inverse_of:  :order_items
  )

  belongs_to(
    :watch,
    class_name:  'Watch',
    foreign_key: 'watch_id',
    inverse_of:  :order_items
  )

  validates :quantity, presence: true, numericality: { greater_than_or_equal_to: 1 }
end
