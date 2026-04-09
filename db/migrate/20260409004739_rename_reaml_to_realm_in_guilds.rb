class RenameReamlToRealmInGuilds < ActiveRecord::Migration[8.1]
  def change
    rename_column :guilds, :reaml, :realm
  end
end
