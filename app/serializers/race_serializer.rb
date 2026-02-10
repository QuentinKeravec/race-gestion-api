class RaceSerializer
  # Course unique -> Hash
  def self.from_record(race)
    {
      id: race.id,
      label: race.label,
      totalKm: race.total_km,
      startsAt: race.starts_at,
      endsAt: race.ends_at,
      peopleNb: race.people_nb,
      eventId: race.event_id,
      routeGeometry: format_route_geometry(race.route_geometry),
      createdAt: race.created_at,
      updatedAt: race.updated_at
    }
  end

  # Collection de courses -> Array<Hash>
  def self.from_collection(races)
    races.map { |r| from_record(r) }
  end

  def self.format_route_geometry(raw)
    return nil if raw.nil?

    {
      type: raw["type"],
      coordinates: raw["coordinates"]
    }
  end

end
