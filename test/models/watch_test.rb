# == Schema Information
#
# Table name: watches
#
#  id                 :bigint           not null, primary key
#  color              :string
#  description        :text
#  display            :string
#  illuminated        :boolean
#  image_url          :string
#  inventory_quantity :integer
#  logo_featured      :boolean
#  movement           :string
#  name               :string
#  price              :decimal(, )
#  strap_type         :string
#  created_at         :datetime         not null
#  updated_at         :datetime         not null
#
require "test_helper"

class WatchTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
