class AddIndexToFees < ActiveRecord::Migration[8.1]
  def change
    add_index :fees, [:brand_id, :outlet_id, :charge_id], unique: true
  end
end
