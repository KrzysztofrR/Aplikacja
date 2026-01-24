class Umiejetnosc < ApplicationRecord
  has_many :pracownik_umiejetnoscis
  has_many :pracowniks, through: :pracownik_umiejetnoscis
end
