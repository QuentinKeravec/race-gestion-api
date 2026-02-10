class StationTypeSerializer
  # Type Station unique -> Hash
  def self.from_record(station_type)
    {
      id:        station_type.id,
      label:     station_type.label,
      code:      station_type.code,
      createdAt: station_type.created_at,
      updatedAt: station_type.updated_at
    }
  end

  # Collection de types -> Array<Hash>
  def self.from_collection(station_types)
    station_types.map { |s| from_record(s) }
  end

end
