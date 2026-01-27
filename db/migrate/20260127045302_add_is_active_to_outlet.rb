class AddIsActiveToOutlet < ActiveRecord::Migration[8.1]
  def change
    add_column :outlets, :is_active, :boolean
  end
end
