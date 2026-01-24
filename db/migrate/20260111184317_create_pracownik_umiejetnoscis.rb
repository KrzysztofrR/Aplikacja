class CreatePracownikUmiejetnoscis < ActiveRecord::Migration[8.0]
  def change
    create_table :pracownik_umiejetnoscis do |t|
      t.references :pracownik, null: false, foreign_key: true
      t.references :umiejetnosc, null: false, foreign_key: true

      t.timestamps
    end
  end
end
