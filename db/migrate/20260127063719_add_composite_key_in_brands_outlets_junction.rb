class AddCompositeKeyInBrandsOutletsJunction < ActiveRecord::Migration[8.1]
  def change
    add_index :brand_outlet_junctions, [:brand_id, :outlet_id], unique: true
  end
end
