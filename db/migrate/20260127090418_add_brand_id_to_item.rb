class AddBrandIdToItem < ActiveRecord::Migration[8.1]
  def change
    add_column :items, :brand_id, :integer
  end
end
