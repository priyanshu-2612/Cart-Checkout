class AddBrandIdToFees < ActiveRecord::Migration[8.1]
  def change
    add_column :fees, :brand_id, :integer
  end
end
