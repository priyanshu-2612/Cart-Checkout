class AddIsActiveToMenu < ActiveRecord::Migration[8.1]
  def change
    add_column :item, :is_active, :boolean
  end
end
