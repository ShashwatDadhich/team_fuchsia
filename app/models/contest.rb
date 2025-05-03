# frozen_string_literal: true

# == Schema Information
#
# Table name: contests
#
#  id          :bigint           not null, primary key
#  description :text
#  end_date    :datetime
#  start_date  :datetime
#  title       :string
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#
class Contest < ApplicationRecord
  validates :title, :description, presence: true # must have a title and description
  validates :end_date, comparison: { greater_than: :start_date }

  has_many(
    :contest_submissions,
    class_name:  'ContestSubmission',
    foreign_key: 'contest_id',
    inverse_of:  :contest
  )
end
