# frozen_string_literal: true

# == Schema Information
#
# Table name: user_profiles
#
#  id           :bigint           not null, primary key
#  first_name   :string
#  last_name    :string
#  phone_number :string
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#  user_id      :bigint
#
# Indexes
#
#  index_user_profiles_on_user_id  (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (user_id => users.id)
#
class UserProfile < ApplicationRecord
  belongs_to(
    :user,
    class_name:  'User',
    foreign_key: 'user_id',
    inverse_of:  :user_profile
  )

  has_many(
    :payment_infos,
    class_name:  'PaymentInfo',
    foreign_key: 'user_profile_id',
    inverse_of:  :user_profile,
    dependent:   :destroy
  )

  has_many(
    :addresses,
    class_name:  'Address',
    foreign_key: 'user_profile_id',
    inverse_of:  :user_profile,
    dependent:   :destroy
  )

  has_one(
    :cart,
    class_name:  'Cart',
    foreign_key: 'user_profile_id',
    inverse_of:  :user_profile,
    dependent:   :destroy
  )

  has_many(
    :orders,
    class_name:  'Order',
    foreign_key: 'user_profile_id',
    inverse_of:  :user_profile,
    dependent:   :nullify
  )

  has_many(
    :contest_submissions,
    class_name:  'ContestSubmission',
    foreign_key: 'user_profile_id',
    inverse_of:  :user_profile,
    dependent:   :destroy
  )

  has_many(:favorites, dependent: :destroy)
  has_many(:favorite_watches, through: :favorites, source: :watch)
  has_many(:reviews, dependent: :nullify)
  validates :user_id, :first_name, presence: true # I set up the method in user.rb to set first_name to their email
end
