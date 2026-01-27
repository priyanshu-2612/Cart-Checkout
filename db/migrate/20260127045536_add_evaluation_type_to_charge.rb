class AddEvaluationTypeToCharge < ActiveRecord::Migration[8.1]
  def change
    add_column :charges, :evaluation_type, :string
  end
end
