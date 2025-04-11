# == Schema Information
#
# Table name: watch_characters
#
#  id           :bigint           not null, primary key
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#  character_id :bigint           not null
#  watch_id     :bigint           not null
#
# Indexes
#
#  index_watch_characters_on_character_id  (character_id)
#  index_watch_characters_on_watch_id      (watch_id)
#
# Foreign Keys
#
#  fk_rails_...  (character_id => characters.id)
#  fk_rails_...  (watch_id => watches.id)
#
require "test_helper"

class WatchCharacterTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
