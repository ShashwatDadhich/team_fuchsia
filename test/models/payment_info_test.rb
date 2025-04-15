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
require "test_helper"

class PaymentInfoTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
