class Shop < ApplicationRecord
  has_many :gears

  validates :name, presence: true
end
