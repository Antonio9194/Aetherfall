class InventoryItem < ApplicationRecord
  belongs_to :adventurer
  belongs_to :gear
end
