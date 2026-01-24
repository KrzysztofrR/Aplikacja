class CreatePracownikProjekties < ActiveRecord::Migration[8.0]
  def change
    create_table :pracownik_projekties do |t|
      t.references :pracownik, null: false, foreign_key: true
      t.references :projekt, null: false, foreign_key: true

      t.timestamps
    end
  end
end
