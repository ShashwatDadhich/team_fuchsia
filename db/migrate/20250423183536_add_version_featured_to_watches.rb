class AddVersionFeaturedToWatches < ActiveRecord::Migration[7.1]
  def change
    add_column :watches, :version_featured, :string
  end
end
