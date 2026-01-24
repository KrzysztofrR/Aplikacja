# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2026_01_24_080116) do
  create_table "opinia", force: :cascade do |t|
    t.integer "pracownik_id", null: false
    t.integer "ocena"
    t.text "komentarz"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["pracownik_id"], name: "index_opinia_on_pracownik_id"
  end

  create_table "pracownik_projekties", force: :cascade do |t|
    t.integer "pracownik_id", null: false
    t.integer "projekt_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["pracownik_id"], name: "index_pracownik_projekties_on_pracownik_id"
    t.index ["projekt_id"], name: "index_pracownik_projekties_on_projekt_id"
  end

  create_table "pracownik_umiejetnoscis", force: :cascade do |t|
    t.integer "pracownik_id", null: false
    t.integer "umiejetnosc_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["pracownik_id"], name: "index_pracownik_umiejetnoscis_on_pracownik_id"
    t.index ["umiejetnosc_id"], name: "index_pracownik_umiejetnoscis_on_umiejetnosc_id"
  end

  create_table "pracowniks", force: :cascade do |t|
    t.string "imie"
    t.string "nazwisko"
    t.string "stanowisko"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "projekts", force: :cascade do |t|
    t.string "nazwa"
    t.text "opis"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "umiejetnoscs", force: :cascade do |t|
    t.string "nazwa"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "opinia", "Pracowniks", column: "pracownik_id"
  add_foreign_key "pracownik_projekties", "pracowniks"
  add_foreign_key "pracownik_projekties", "projekts"
  add_foreign_key "pracownik_umiejetnoscis", "pracowniks"
  add_foreign_key "pracownik_umiejetnoscis", "umiejetnoscs"
end
