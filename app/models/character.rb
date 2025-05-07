# frozen_string_literal: true

# == Schema Information
#
# Table name: characters
#
#  id         :bigint           not null, primary key
#  name       :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
class Character < ApplicationRecord
  has_many(
    :watch_characters,
    class_name:  'WatchCharacter',
    foreign_key: 'character_id',
    inverse_of:  :character,
    dependent:   :destroy
  )
  has_many :watches, through: :watch_characters

  def self.ransackable_attributes(auth_object = nil)
    ["id", "name", "created_at", "updated_at"]
  end

  def this_character
    self
  end
end
