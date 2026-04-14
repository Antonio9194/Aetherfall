class AddUserToAdventurers < ActiveRecord::Migration[8.1]
  def change
    add_reference :adventurers, :user, null: true, foreign_key: true
  end
end
