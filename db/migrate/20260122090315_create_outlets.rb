class CreateOutlets < ActiveRecord::Migration[8.1]
  def change
    create_table :outlets do |t|
      t.string :name

      t.timestamps
    end
  end
end
