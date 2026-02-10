class EventSerializer
  # Event unique -> Hash
  def self.from_record(event)
    {
      id:         event.id,
      label:      event.label,
      city:       event.city,
      archived:   event.archived,
      startsAt:  event.starts_at,
      endsAt:    event.ends_at,
      # exemple : champ calculé, formatage possible ici
      createdAt: event.created_at,
      updatedAt: event.updated_at
    }
  end

  # Collection d'events -> Array<Hash>
  def self.from_collection(events)
    events.map { |e| from_record(e) }
  end

end
