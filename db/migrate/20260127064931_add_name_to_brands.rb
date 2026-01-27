class AddNameToBrands < ActiveRecord::Migration[8.1]
  def change
    add_column :brands, :name, :string
  end
end
