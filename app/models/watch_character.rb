# frozen_string_literal: true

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
class WatchCharacter < ApplicationRecord
  belongs_to(
    :watch,
    class_name:  'Watch',
    foreign_key: 'watch_id',
    inverse_of:  :watch_characters
  )
  belongs_to(
    :character,
    class_name:  'Character',
    foreign_key: 'character_id',
    inverse_of:  :watch_characters
  )
end
