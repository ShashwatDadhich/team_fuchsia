# frozen_string_literal: true

# == Schema Information
#
# Table name: addresses
#
#  id              :bigint           not null, primary key
#  address_line1   :string
#  address_line2   :string
#  city            :string
#  country         :string
#  state           :string
#  zip             :string
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#  payment_info_id :bigint
#  user_profile_id :bigint
#
# Indexes
#
#  index_addresses_on_payment_info_id  (payment_info_id)
#  index_addresses_on_user_profile_id  (user_profile_id)
#
# Foreign Keys
#
#  fk_rails_...  (payment_info_id => payment_infos.id)
#  fk_rails_...  (user_profile_id => user_profiles.id)
#
class Address < ApplicationRecord
  belongs_to(
    :user_profile,
    class_name:  'UserProfile',
    foreign_key: 'user_profile_id',
    inverse_of:  :addresses,
    optional:    true
  )

  belongs_to(
    :payment_info,
    class_name:  'PaymentInfo',
    foreign_key: 'payment_info_id',
    inverse_of:  :address,
    optional:    true
  )

  has_many(
    :orders,
    class_name:  'Order',
    foreign_key: 'address_id',
    inverse_of:  :address,
    dependent:   :destroy
  )
  validates :address_line1, :city, :state, :zip, :country, presence: true
end
