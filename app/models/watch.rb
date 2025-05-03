# frozen_string_literal: true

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
class Watch < ApplicationRecord
  # setting up allowable movement, straps, and displays
  MOVEMENT = %w[Mechanical Automatic Quartz].freeze
  STRAP_TYPE = %w[Metal Leather Nylon].freeze
  DISPLAY = %w[Analog Digital].freeze

  validates :name, :description, presence: true # must have a name and description
  validates :inventory_quantity, numericality: { greater_than_or_equal_to: 0 } # no negative inventory
  validates :price, numericality: { greater_than_or_equal_to: 0.01 } # minimum price, 1 penny
  # making sure movement, straps and displays are the allowable values
  validates :movement, inclusion: { in: MOVEMENT }
  validates :strap_type, inclusion: { in: STRAP_TYPE }
  validates :display, inclusion: { in: DISPLAY }

  has_many(
    :watch_characters,
    class_name:  'WatchCharacter',
    foreign_key: 'watch_id',
    inverse_of:  :watch,
    dependent:   :destroy
  )
  has_many :characters, through: :watch_characters
  has_many :reviews

end

def average_rating
  return 0 if reviews.empty?
  reviews.average(:rating).round(1) # You can change precision
end
