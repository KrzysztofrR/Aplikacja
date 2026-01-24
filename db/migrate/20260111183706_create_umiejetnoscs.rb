class CreateUmiejetnoscs < ActiveRecord::Migration[8.0]
  def change
    create_table :umiejetnoscs do |t|
      t.string :nazwa

      t.timestamps
    end
  end
end
