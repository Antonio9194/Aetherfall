class CreateGears < ActiveRecord::Migration[8.1]
  def change
    create_table :gears do |t|
      t.string :name
      t.integer :gear_type
      t.integer :rarity
      t.references :shop, null: false, foreign_key: true

      t.timestamps
    end
  end
end
