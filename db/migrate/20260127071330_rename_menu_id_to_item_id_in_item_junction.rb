class RenameMenuIdToItemIdInItemJunction < ActiveRecord::Migration[8.1]
  def change
    rename_column :item_tag_junctions,:menu_id , :item_id
  end
end
