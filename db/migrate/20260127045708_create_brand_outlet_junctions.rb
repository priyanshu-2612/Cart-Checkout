class CreateBrandOutletJunctions < ActiveRecord::Migration[8.1]
  def change
    create_table :brand_outlet_junctions do |t|
      t.integer :brand_id
      t.integer :outlet_id

      t.timestamps
    end
  end
end
