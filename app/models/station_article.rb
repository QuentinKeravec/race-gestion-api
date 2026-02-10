class StationArticle < ApplicationRecord
  belongs_to :station
  belongs_to :article
end
