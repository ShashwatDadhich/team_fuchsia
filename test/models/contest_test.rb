# == Schema Information
#
# Table name: contests
#
#  id          :bigint           not null, primary key
#  description :text
#  end_date    :datetime
#  start_date  :datetime
#  title       :string
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#
require "test_helper"

class ContestTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
