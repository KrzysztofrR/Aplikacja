class Opinium < ApplicationRecord
  belongs_to :pracownik, class_name: "Pracownik", foreign_key: "pracownik_id"
end
