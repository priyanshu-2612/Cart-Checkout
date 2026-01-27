class CreateBrands < ActiveRecord::Migration[8.1]
  def change
    create_table :brands do |t|
      t.integer :brand_id
      t.boolean :is_active

      t.timestamps
    end
  end
end
