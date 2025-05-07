# frozen_string_literal: true

# == Schema Information
#
# Table name: orders
#
#  id              :bigint           not null, primary key
#  order_date      :datetime
#  order_status    :string
#  total_amount    :decimal(, )
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#  address_id      :bigint
#  payment_info_id :bigint
#  user_profile_id :bigint
#
# Indexes
#
#  index_orders_on_address_id       (address_id)
#  index_orders_on_payment_info_id  (payment_info_id)
#  index_orders_on_user_profile_id  (user_profile_id)
#
# Foreign Keys
#
#  fk_rails_...  (address_id => addresses.id)
#  fk_rails_...  (payment_info_id => payment_infos.id)
#  fk_rails_...  (user_profile_id => user_profiles.id)
#
class Order < ApplicationRecord
  belongs_to(
    :user_profile,
    class_name:  'UserProfile',
    foreign_key: 'user_profile_id',
    inverse_of:  :orders
  )
  belongs_to(
    :payment_info,
    class_name:  'PaymentInfo',
    foreign_key: 'payment_info_id',
    inverse_of:  :orders,
    optional:    true
  )
  belongs_to(
    :address,
    class_name:  'Address',
    foreign_key: 'address_id',
    inverse_of:  :orders,
    optional:    true
  )

  has_many(
    :order_items,
    class_name:  'OrderItem',
    foreign_key: 'order_id',
    inverse_of:  :order,
    dependent:   :destroy
  )

  has_many :reviews, dependent: :nullify
end
