class RenameMenuToItem < ActiveRecord::Migration[8.1]
  def change
    rename_table :menus, :items
  end
end
