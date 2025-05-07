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
#  inventory_quantity :integer
#  logo_featured      :boolean
#  movement           :string
#  name               :string
#  price              :decimal(, )
#  strap_type         :string
#  version_featured   :string
#  created_at         :datetime         not null
#  updated_at         :datetime         not null
#
class Watch < ApplicationRecord
  # setting up allowable movement, straps, and displays
  MOVEMENT = %w[Mechanical Automatic Quartz Smart].freeze
  STRAP_TYPE = %w[Metal Leather Nylon].freeze
  DISPLAY = %w[Analog Digital].freeze
  VERSION = %w[Anime Manga Live-Action].freeze

  validates :name, :description, presence: true # must have a name and description
  validates :inventory_quantity, numericality: { greater_than_or_equal_to: 0 } # no negative inventory
  validates :price, numericality: { greater_than_or_equal_to: 0.01 } # minimum price, 1 penny
  # making sure movement, straps and displays are the allowable values
  validates :movement, inclusion: { in: MOVEMENT }
  validates :strap_type, inclusion: { in: STRAP_TYPE }
  validates :display, inclusion: { in: DISPLAY }
  validates :version_featured, inclusion: { in: VERSION }

  has_one_attached :figure_image

  has_many(
    :watch_characters,
    class_name:  'WatchCharacter',
    foreign_key: 'watch_id',
    inverse_of:  :watch,
    dependent:   :destroy
  )
  has_many(
    :order_items,
    class_name:  'OrderItem',
    foreign_key: 'watch_id',
    inverse_of:  :watch,
    dependent:   :destroy
  )

  has_many :characters, through: :watch_characters
  accepts_nested_attributes_for :characters

  has_many :favorites, dependent: :destroy
  has_many :favorited_by_users, through: :favorites, source: :user
  has_many :cart_items, dependent: :destroy
  has_many :reviews, dependent: :destroy

  def self.ransackable_associations(auth_object = nil)
    ['characters']
  end

  def self.ransackable_attributes(auth_object = nil)
    [
      'name',
      'price',
      'strap_type', 'movement', 'display', 'color',
      'price_gteq', 'price_lteq',
      'description'
      # "characters_name",
    ]
  end

  def average_rating
    if reviews.any?
      reviews.average(:rating).round(1)
    else
      nil
    end
  end

  def character_ids
    ids = []
    characters.each do |c|
      ids.append(c.id)
    end
    ids
  end
end
