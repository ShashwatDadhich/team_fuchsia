# frozen_string_literal: true

# == Schema Information
#
# Table name: payment_infos
#
#  id              :bigint           not null, primary key
#  card_number     :string
#  card_type       :string
#  cvv             :integer
#  expiry_date     :date
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#  user_profile_id :bigint
#
# Indexes
#
#  index_payment_infos_on_user_profile_id  (user_profile_id)
#
# Foreign Keys
#
#  fk_rails_...  (user_profile_id => user_profiles.id)
#
class PaymentInfo < ApplicationRecord
  belongs_to(
    :user_profile,
    class_name:  'UserProfile',
    foreign_key: 'user_profile_id',
    inverse_of:  :payment_infos
  )

  has_one(
    :address,
    class_name:  'Address',
    foreign_key: 'payment_info_id',
    inverse_of:  :payment_info,
    dependent:   :destroy
  )

  has_many(
    :orders,
    class_name:  'Order',
    foreign_key: 'payment_info_id',
    inverse_of:  :payment_info,
    dependent:   :destroy
  )
end
