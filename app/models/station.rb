class Station < ApplicationRecord
  belongs_to :race

  has_many :station_station_types, dependent: :destroy
  has_many :station_types, through: :station_station_types

  validates :lat, :lng, presence: true
end
