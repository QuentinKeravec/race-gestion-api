class UserSerializer
def self.generate_picture_url(user)
  if user.picture.attached?
    begin
      return Rails.application.routes.url_helpers.rails_blob_url(
        user.picture,
        host: 'localhost:3000'
      )
    rescue => e
      puts "❌ ERREUR URL_FOR : #{e.message}"
      return nil
    end
  end
  nil
end

  # User unique -> Hash
  def self.from_record(user)
    {
      id:          user.id,
      firstname:   user.firstname,
      lastname:    user.lastname,
      email:       user.email,
      admin:       user.admin,
      createdAt:   user.created_at,
      updatedAt:   user.updated_at,
      pictureUrl: generate_picture_url(user)
    }
  end

  # Collection de users -> Array<Hash>
  def self.from_collection(users)
    users.map { |u| from_record(u) }
  end

end
