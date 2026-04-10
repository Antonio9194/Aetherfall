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

ActiveRecord::Schema[8.1].define(version: 2026_04_09_074803) do
  create_table "adventurers", force: :cascade do |t|
    t.integer "class_type"
    t.datetime "created_at", null: false
    t.integer "guild_id", null: false
    t.integer "level"
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["guild_id"], name: "index_adventurers_on_guild_id"
  end

  create_table "gears", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "gear_type"
    t.string "name"
    t.integer "rarity"
    t.integer "shop_id", null: false
    t.datetime "updated_at", null: false
    t.index ["shop_id"], name: "index_gears_on_shop_id"
  end

  create_table "guilds", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.string "realm"
    t.datetime "updated_at", null: false
  end

  create_table "shops", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "adventurers", "guilds"
  add_foreign_key "gears", "shops"
end
