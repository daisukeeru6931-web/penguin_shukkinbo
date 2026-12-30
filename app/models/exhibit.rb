class Exhibit < ApplicationRecord
  belongs_to :species
  belongs_to :aquarium

  validates :species_id, uniqueness: { scope: :aquarium_id }
end
