class RenameMenuTageJunction < ActiveRecord::Migration[8.1]
  def change
    rename_table :menu_tag_junctions, :item_tag_junctions
  end
end
