class CreateGuilds < ActiveRecord::Migration[8.1]
  def change
    create_table :guilds do |t|
      t.string :name
      t.string :reaml

      t.timestamps
    end
  end
end
