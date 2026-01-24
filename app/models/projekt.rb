class Projekt < ApplicationRecord
  has_many :pracownik_projekties
  has_many :pracowniks, through: :pracownik_projekties
end
