class CreateAdventurers < ActiveRecord::Migration[8.1]
  def change
    create_table :adventurers do |t|
      t.string :name
      t.integer :class_type
      t.integer :level
      t.references :guild, null: false, foreign_key: true

      t.timestamps
    end
  end
end
