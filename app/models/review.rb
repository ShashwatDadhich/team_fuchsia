# frozen_string_literal: true

# == Schema Information
#
# Table name: reviews
#
#  id              :bigint           not null, primary key
#  body            :text
#  comment         :text
#  rating          :integer
#  title           :string
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#  order_id        :bigint           not null
#  user_profile_id :bigint           not null
#  watch_id        :bigint           not null
#
# Indexes
#

#  index_reviews_on_order_id         (order_id)
#  index_reviews_on_user_profile_id  (user_profile_id)
#  index_reviews_on_watch_id         (watch_id)
#
# Foreign Keys
#  fk_rails_...  (order_id => orders.id)
#  fk_rails_...  (user_profile_id => user_profiles.id)
#  fk_rails_...  (watch_id => watches.id)
#
class Review < ApplicationRecord
  belongs_to :user_profile
  belongs_to :watch
  belongs_to :order
  validates :comment, presence: true, length: { minimum: 5 }
  validates :rating, presence:     true,
                     numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 5 }
end
