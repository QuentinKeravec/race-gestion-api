class StationSerializer
  # Station unique -> Hash
  def self.from_record(station)
    {
      id:        station.id,
      label:     station.label,
      km_mark:   station.km_mark,
      lat:       station.lat,
      lng:       station.lng,
      position:  station.position,
      raceId:    station.race_id,
      notes:     station.notes,
      createdAt: station.created_at,
      updatedAt: station.updated_at
    }
  end

  # Collection de stations -> Array<Hash>
  def self.from_collection(stations)
    stations.map { |s| from_record(s) }
  end

end
