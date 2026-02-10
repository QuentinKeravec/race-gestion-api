class Article < ApplicationRecord
  has_many :station_articles, dependent: :destroy
  has_many :stations, through: :station_articles
end
