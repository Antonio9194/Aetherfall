class Adventurer < ApplicationRecord
  belongs_to :guild
  belongs_to :user

  has_many :inventory_items
  has_many :gears, through: :inventory_items

  enum :class_type, { warrior: 0, spellcaster: 1, assassin: 2 }

  validates :name, presence: true
  validates :level,  presence: true, numericality: { greater_than: 0, smaller_than_or_equal_to: 300 }
  validates :class_type, presence: true

def class_img
  case class_type
  when "warrior" then "knight.png"
  when "spellcaster" then "magician.png"
  when "assassin" then "assassin.png"
  end
end
end
