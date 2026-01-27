class CreateMenus < ActiveRecord::Migration[8.1]
  def change
    create_table :menus do |t|
      t.string :name
      t.integer :quantity
      t.float :price
      t.float :discounted_cost

      t.timestamps
    end
  end
end
