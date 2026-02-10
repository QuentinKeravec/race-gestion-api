class Race < ApplicationRecord
  belongs_to :event
  has_many :stations, dependent: :destroy
  validate :route_geometry_is_valid

  private

  def route_geometry_is_valid
    return if route_geometry.nil? # pas de tracé → OK

    unless route_geometry.is_a?(Hash) &&
           route_geometry["type"] == "LineString" &&
           route_geometry["coordinates"].is_a?(Array)
      errors.add(:route_geometry, "must be a valid GeoJSON LineString")
    end
  end
end
