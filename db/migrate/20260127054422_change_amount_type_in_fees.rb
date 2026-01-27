class ChangeAmountTypeInFees < ActiveRecord::Migration[8.1]
  def change
     execute <<~SQL
      ALTER TABLE fees
      ALTER COLUMN amount
      TYPE numeric(8,2)
      USING amount::numeric(8,2);
    SQL
  end
end
