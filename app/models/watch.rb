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
  has_many(
    :watch_characters,
    class_name:  'WatchCharacter',
    foreign_key: 'watch_id',
    inverse_of:  :watch,
    dependent:   :destroy
  )
  has_many :characters, through: :watch_characters
end
