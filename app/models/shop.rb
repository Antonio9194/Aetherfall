class Shop < ApplicationRecord
  has_many :gears
  belongs_to :user

  validates :name, presence: true
end
