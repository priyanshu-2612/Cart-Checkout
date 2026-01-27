class ChangeChargeAmountToString < ActiveRecord::Migration[8.1]
  def change
    change_column :fees, :amount, :string
  end
end
