class Pracownik < ApplicationRecord
  has_many :pracownik_projekties
  has_many :projekts, through: :pracownik_projekties

  has_many :pracownik_umiejetnoscis
  has_many :umiejetnoscs, through: :pracownik_umiejetnoscis
  has_many :opinia, dependent: :destroy


end
