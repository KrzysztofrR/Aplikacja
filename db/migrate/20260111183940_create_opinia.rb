class CreateOpinia < ActiveRecord::Migration[8.0]
  def change
    create_table :opinia do |t|
      t.references :Pracownik, null: false, foreign_key: true
      t.integer :ocena
      t.text :komentarz

      t.timestamps
    end
  end
end
