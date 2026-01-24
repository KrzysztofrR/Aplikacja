class PracownikProjekty < ApplicationRecord
  belongs_to :pracownik
  belongs_to :projekt
end
