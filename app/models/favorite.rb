# frozen_string_literal: true

# == Schema Information
#
# Table name: favorites
#
#  id              :bigint           not null, primary key
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#  user_profile_id :bigint
#  watch_id        :bigint           not null
#
# Indexes
#
#  index_favorites_on_user_profile_id  (user_profile_id)
#  index_favorites_on_watch_id         (watch_id)
#
# Foreign Keys
#
#  fk_rails_...  (user_profile_id => user_profiles.id)
#  fk_rails_...  (watch_id => watches.id)
#
class Favorite < ApplicationRecord
  belongs_to :user_profile
  belongs_to :watch

  validates :user_profile_id, uniqueness: { scope: :watch_id } # prevent duplicates
end
