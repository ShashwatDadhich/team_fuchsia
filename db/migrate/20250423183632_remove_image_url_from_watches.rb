class RemoveImageUrlFromWatches < ActiveRecord::Migration[7.1]
  def change
    remove_column :watches, :image_url, :string
  end
end
