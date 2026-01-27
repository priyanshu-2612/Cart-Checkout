class CreateMenuTagJunctions < ActiveRecord::Migration[8.1]
  def change
    create_table :menu_tag_junctions do |t|
      t.integer :menu_id
      t.integer :tag_id

      t.timestamps
    end
  end
end
