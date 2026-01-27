class DeleteBrandIdFromBrands < ActiveRecord::Migration[8.1]
  def change
    remove_column :brands, :brand_id #adding a third parameter (type) makes this migration reversible
  end
end
