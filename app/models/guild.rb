class Guild < ApplicationRecord
  has_many :adventurers, dependent: :destroy

  validates :name, presence: true
  validates :realm, presence: true
end
