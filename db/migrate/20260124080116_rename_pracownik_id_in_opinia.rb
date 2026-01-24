class RenamePracownikIdInOpinia < ActiveRecord::Migration[8.0]
  def change
    remove_index :opinia, name: "index_opinia_on_Pracownik_id"
    rename_column :opinia, :Pracownik_id, :pracownik_id
    add_index :opinia, :pracownik_id
  end
end