class Gear < ApplicationRecord
  belongs_to :shop

  has_many :inventory_items
  has_many :adventurers, through: :inventory_items

  enum :gear_type, {
    helm: 0,
    cape: 1,
    gloves: 2,
    armor: 3,
    boots: 4,
    sword: 5,
    daggers: 6,
    shield: 7,
    staff: 8,
    wand: 9
   }
   enum :rarity, { common: 0, rare: 1, epic: 2, legendary: 3 }

   validates :name, presence: true
   validates :gear_type, presence: true
   validates :rarity, presence: true

   def price
     case rarity
     when "common" then 100
     when "rare" then 300
     when "epic" then 700
     when "legendary" then 1500
     end
   end

   def gear_icon
    case gear_type
    when "helm" then "helmet.png"
    when "cape" then "cape.png"
    when "gloves" then "gloves.png"
    when "armor" then "armor.png"
    when "boots" then "boots.png"
    when "sword" then "sword.png"
    when "daggers" then "daggers.png"
    when "shield" then "shield.png"
    when "staff" then "staff.png"
    when "wand" then "wand.png"
    end
   end
end
