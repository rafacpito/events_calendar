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

ActiveRecord::Schema[8.1].define(version: 2026_04_24_055826) do
  create_table "turns", force: :cascade do |t|
    t.datetime "chosen_at", null: false
    t.datetime "created_at", null: false
    t.string "turn_type", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_turns_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.integer "queue_position", null: false
    t.integer "skip_count", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["queue_position"], name: "index_users_on_queue_position", unique: true
  end

  add_foreign_key "turns", "users"
end
