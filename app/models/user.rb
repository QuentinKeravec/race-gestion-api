class User < ApplicationRecord
  has_one_attached :picture
  has_many :event_users, dependent: :destroy
  has_many :events, through: :event_users
  has_many :races, through: :events
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :jwt_authenticatable,
         jwt_revocation_strategy: JwtDenylist
end
