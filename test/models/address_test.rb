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
require "test_helper"

class AddressTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
