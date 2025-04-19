# frozen_string_literal: true

# == Schema Information
#
# Table name: carts
#
#  id              :bigint           not null, primary key
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#  user_profile_id :bigint
#
# Indexes
#
#  index_carts_on_user_profile_id  (user_profile_id)
#
# Foreign Keys
#
#  fk_rails_...  (user_profile_id => user_profiles.id)
#
class Cart < ApplicationRecord
  belongs_to(
    :user_profile,
    class_name:  'UserProfile',
    foreign_key: 'user_profile_id',
    inverse_of:  :carts
  )
  has_many(
    :cart_items,
    class_name:  'CartItem',
    foreign_key: 'cart_id',
    inverse_of:  :cart,
    dependent:   :destroy
  )
end
