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
<<<<<<< HEAD
#  user_profile_id :bigint
=======
#  order_id        :bigint           not null
#  user_profile_id :bigint           not null
>>>>>>> 793900a50c98ea0f73f0a464610ea32056a1b453
#  watch_id        :bigint           not null
#
# Indexes
#
<<<<<<< HEAD
=======
#  index_reviews_on_order_id         (order_id)
>>>>>>> 793900a50c98ea0f73f0a464610ea32056a1b453
#  index_reviews_on_user_profile_id  (user_profile_id)
#  index_reviews_on_watch_id         (watch_id)
#
# Foreign Keys
#
<<<<<<< HEAD
=======
#  fk_rails_...  (order_id => orders.id)
>>>>>>> 793900a50c98ea0f73f0a464610ea32056a1b453
#  fk_rails_...  (user_profile_id => user_profiles.id)
#  fk_rails_...  (watch_id => watches.id)
#
require "test_helper"

class ReviewTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
