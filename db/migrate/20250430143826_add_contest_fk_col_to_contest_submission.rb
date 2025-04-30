# frozen_string_literal: true

class AddContestFkColToContestSubmission < ActiveRecord::Migration[7.1]
  def change
    add_reference :contest_submissions, :contest, foreign_key: true
  end
end
