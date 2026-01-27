class AddIndexItemsTagJunction < ActiveRecord::Migration[8.1]
  def change
    add_index :item_tag_junctions, [:item_id, :tag_id], unique: true
  end
end
