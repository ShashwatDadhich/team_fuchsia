class CreateWatchCharacters < ActiveRecord::Migration[7.1]
  def change
    create_table :watch_characters do |t|
      t.references :watch, null: false, foreign_key: true
      t.references :character, null: false, foreign_key: true

      t.timestamps
    end
  end
end
