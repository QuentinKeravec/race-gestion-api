class StationType < ApplicationRecord
  has_many :station_station_types, dependent: :destroy
  has_many :stations, through: :station_station_types
end
