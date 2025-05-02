# frozen_string_literal: true

# == Schema Information
#
# Table name: contest_submissions
#
#  id              :bigint           not null, primary key
#  caption         :string
#  is_winner       :boolean
#  submission_date :datetime
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#  contest_id      :bigint
#  user_profile_id :bigint
#
# Indexes
#
#  index_contest_submissions_on_contest_id       (contest_id)
#  index_contest_submissions_on_user_profile_id  (user_profile_id)
#
# Foreign Keys
#
#  fk_rails_...  (contest_id => contests.id)
#  fk_rails_...  (user_profile_id => user_profiles.id)
#
class ContestSubmission < ApplicationRecord
  belongs_to(
    :user_profile,
    class_name:  'UserProfile',
    foreign_key: 'user_profile_id',
    inverse_of:  :contest_submissions
  )

  belongs_to(
    :contest,
    class_name:  'Contest',
    foreign_key: 'contest_id',
    inverse_of:  :contest_submissions
  )

  has_one_attached :figure_image

  validates :caption, presence: true
end
