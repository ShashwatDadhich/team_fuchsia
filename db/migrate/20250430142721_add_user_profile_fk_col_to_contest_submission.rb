# frozen_string_literal: true

class AddUserProfileFkColToContestSubmission < ActiveRecord::Migration[7.1]
  def change
    add_reference :contest_submissions, :user_profile, foreign_key: true
  end
end
