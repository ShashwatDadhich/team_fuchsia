class CreateReviews < ActiveRecord::Migration[7.1]
  def change
    create_table :reviews do |t|
      t.string :title
      t.text :body
      t.references :user, null: false, foreign_key: true
      t.references :watch, null: false, foreign_key: true

      t.timestamps
    end
  end
end
