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

ActiveRecord::Schema[8.1].define(version: 2026_01_13_035450) do
  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "article_packings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "label"
    t.datetime "updated_at", null: false
  end

  create_table "articles", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "label"
    t.datetime "updated_at", null: false
  end

  create_table "event_users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "event_id", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["event_id"], name: "index_event_users_on_event_id"
    t.index ["user_id"], name: "index_event_users_on_user_id"
  end

  create_table "events", force: :cascade do |t|
    t.boolean "archived"
    t.string "city"
    t.datetime "created_at", null: false
    t.datetime "ends_at"
    t.string "label"
    t.datetime "starts_at"
    t.datetime "updated_at", null: false
  end

  create_table "jwt_denylists", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "exp"
    t.string "jti"
    t.datetime "updated_at", null: false
    t.index ["jti"], name: "index_jwt_denylists_on_jti"
  end

  create_table "race_station_station_types", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "race_station_id", null: false
    t.integer "station_type_id", null: false
    t.datetime "updated_at", null: false
    t.index ["race_station_id"], name: "index_race_station_station_types_on_race_station_id"
    t.index ["station_type_id"], name: "index_race_station_station_types_on_station_type_id"
  end

  create_table "races", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "ends_at"
    t.integer "event_id", null: false
    t.string "label"
    t.integer "people_nb"
    t.json "route_geometry"
    t.datetime "starts_at"
    t.decimal "total_km"
    t.datetime "updated_at", null: false
    t.index ["event_id"], name: "index_races_on_event_id"
  end

  create_table "station_articles", force: :cascade do |t|
    t.integer "article_id", null: false
    t.datetime "created_at", null: false
    t.integer "quantity"
    t.integer "station_id", null: false
    t.datetime "updated_at", null: false
    t.index ["article_id"], name: "index_station_articles_on_article_id"
    t.index ["station_id"], name: "index_station_articles_on_station_id"
  end

  create_table "station_station_types", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "station_id", null: false
    t.integer "station_type_id", null: false
    t.datetime "updated_at", null: false
    t.index ["station_id"], name: "index_station_station_types_on_station_id"
    t.index ["station_type_id"], name: "index_station_station_types_on_station_type_id"
  end

  create_table "station_types", force: :cascade do |t|
    t.string "code"
    t.datetime "created_at", null: false
    t.string "label"
    t.datetime "updated_at", null: false
  end

  create_table "stations", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.decimal "km_mark"
    t.string "label"
    t.decimal "lat", precision: 15, scale: 10, null: false
    t.decimal "lng", precision: 15, scale: 10, null: false
    t.text "notes"
    t.integer "position"
    t.integer "race_id", null: false
    t.datetime "updated_at", null: false
    t.index ["race_id"], name: "index_stations_on_race_id"
  end

  create_table "users", force: :cascade do |t|
    t.boolean "admin", default: false, null: false
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "firstname"
    t.string "lastname"
    t.string "picture"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "event_users", "events"
  add_foreign_key "event_users", "users"
  add_foreign_key "race_station_station_types", "race_stations"
  add_foreign_key "race_station_station_types", "station_types"
  add_foreign_key "races", "events"
  add_foreign_key "station_articles", "articles"
  add_foreign_key "station_articles", "stations"
  add_foreign_key "station_station_types", "station_types"
  add_foreign_key "station_station_types", "stations"
  add_foreign_key "stations", "races"
end
