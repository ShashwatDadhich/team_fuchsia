class AddMovementToWatches < ActiveRecord::Migration[7.1]
  def change
    add_column :watches, :movement, :string
  end
end
