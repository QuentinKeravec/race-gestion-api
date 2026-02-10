class StationStationType < ApplicationRecord
  belongs_to :station
  belongs_to :station_type
end
