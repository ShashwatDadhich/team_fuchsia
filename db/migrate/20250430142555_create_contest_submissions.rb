class CreateContestSubmissions < ActiveRecord::Migration[7.1]
  def change
    create_table :contest_submissions do |t|
      t.string :caption
      t.datetime :submission_date
      t.boolean :is_winner

      t.timestamps
    end
  end
end
