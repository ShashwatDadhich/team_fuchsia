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
require "test_helper"

class OrderItemTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
