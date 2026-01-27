class AddAmountToCharges < ActiveRecord::Migration[8.1]
  def change
    add_column :charges, :amount, :float
  end
end
