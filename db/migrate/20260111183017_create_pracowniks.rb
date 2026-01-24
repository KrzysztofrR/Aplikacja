class CreatePracowniks < ActiveRecord::Migration[8.0]
  def change
    create_table :pracowniks do |t|
      t.string :imie
      t.string :nazwisko
      t.string :stanowisko

      t.timestamps
    end
  end
end
