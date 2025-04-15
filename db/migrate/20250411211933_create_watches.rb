class CreateWatches < ActiveRecord::Migration[7.1]
  def change
    create_table :watches do |t|
      t.string :name
      t.text :description
      t.decimal :price
      t.string :image_url
      t.integer :inventory_quantity
      t.string :strap_type
      t.string :color
      t.string :display
      t.boolean :illuminated
      t.boolean :logo_featured

      t.timestamps
    end
  end
end
