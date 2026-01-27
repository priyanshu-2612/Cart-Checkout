class CreateFees < ActiveRecord::Migration[8.1]
  def change
    create_table :fees do |t|
      t.integer :charge_id
      t.integer :outlet_id
      t.float :amount

      t.timestamps
    end
  end
end
