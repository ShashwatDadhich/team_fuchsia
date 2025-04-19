# == Schema Information
#
# Table name: favorites
#
#  id         :bigint           not null, primary key
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  user_id    :bigint           not null
#  watch_id   :bigint           not null
#
# Indexes
#
#  index_favorites_on_user_id   (user_id)
#  index_favorites_on_watch_id  (watch_id)
#
# Foreign Keys
#
#  fk_rails_...  (user_id => users.id)
#  fk_rails_...  (watch_id => watches.id)
#
class Favorite < ApplicationRecord
  belongs_to :user
  belongs_to :watch

  validates :user_id, uniqueness: { scope: :watch_id }  # prevent duplicates

end
