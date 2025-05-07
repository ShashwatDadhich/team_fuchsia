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

<<<<<<< HEAD
ActiveRecord::Schema[7.1].define(version: 2025_05_05_125127) do
=======
ActiveRecord::Schema[7.1].define(version: 2025_05_06_081009) do
>>>>>>> 793900a50c98ea0f73f0a464610ea32056a1b453
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "addresses", force: :cascade do |t|
    t.string "address_line1"
    t.string "address_line2"
    t.string "city"
    t.string "state"
    t.string "zip"
    t.string "country"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_profile_id"
    t.bigint "payment_info_id"
    t.index ["payment_info_id"], name: "index_addresses_on_payment_info_id"
    t.index ["user_profile_id"], name: "index_addresses_on_user_profile_id"
  end

  create_table "cart_items", force: :cascade do |t|
    t.integer "quantity"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "watch_id"
    t.bigint "cart_id"
    t.index ["cart_id"], name: "index_cart_items_on_cart_id"
    t.index ["watch_id"], name: "index_cart_items_on_watch_id"
  end

  create_table "carts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_profile_id"
    t.index ["user_profile_id"], name: "index_carts_on_user_profile_id"
  end

  create_table "characters", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "contest_submissions", force: :cascade do |t|
    t.string "caption"
    t.datetime "submission_date"
    t.boolean "is_winner"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_profile_id"
    t.bigint "contest_id"
    t.index ["contest_id"], name: "index_contest_submissions_on_contest_id"
    t.index ["user_profile_id"], name: "index_contest_submissions_on_user_profile_id"
  end

  create_table "contests", force: :cascade do |t|
    t.string "title"
    t.text "description"
    t.datetime "start_date"
    t.datetime "end_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "favorites", force: :cascade do |t|
    t.bigint "watch_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_profile_id"
    t.index ["user_profile_id"], name: "index_favorites_on_user_profile_id"
    t.index ["watch_id"], name: "index_favorites_on_watch_id"
  end

  create_table "order_items", force: :cascade do |t|
    t.integer "quantity"
    t.decimal "price_at_purchase"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "order_id", null: false
    t.bigint "watch_id", null: false
    t.decimal "price"
    t.index ["order_id"], name: "index_order_items_on_order_id"
    t.index ["watch_id"], name: "index_order_items_on_watch_id"
  end

  create_table "orders", force: :cascade do |t|
    t.datetime "order_date"
    t.decimal "total_amount"
    t.string "order_status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_profile_id"
    t.bigint "payment_info_id"
    t.bigint "address_id"
    t.index ["address_id"], name: "index_orders_on_address_id"
    t.index ["payment_info_id"], name: "index_orders_on_payment_info_id"
    t.index ["user_profile_id"], name: "index_orders_on_user_profile_id"
  end

  create_table "payment_infos", force: :cascade do |t|
    t.string "card_number"
    t.string "card_type"
    t.date "expiry_date"
    t.integer "cvv"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_profile_id"
    t.index ["user_profile_id"], name: "index_payment_infos_on_user_profile_id"
  end

  create_table "reviews", force: :cascade do |t|
    t.string "title"
    t.text "body"
    t.bigint "watch_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "rating"
    t.text "comment"
<<<<<<< HEAD
    t.bigint "user_profile_id"
=======
    t.bigint "order_id", null: false
    t.bigint "user_profile_id", null: false
    t.index ["order_id"], name: "index_reviews_on_order_id"
>>>>>>> 793900a50c98ea0f73f0a464610ea32056a1b453
    t.index ["user_profile_id"], name: "index_reviews_on_user_profile_id"
    t.index ["watch_id"], name: "index_reviews_on_watch_id"
  end

  create_table "user_profiles", force: :cascade do |t|
    t.string "first_name"
    t.string "last_name"
    t.string "phone_number"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id"
    t.index ["user_id"], name: "index_user_profiles_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "admin", default: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "watch_characters", force: :cascade do |t|
    t.bigint "watch_id", null: false
    t.bigint "character_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_watch_characters_on_character_id"
    t.index ["watch_id"], name: "index_watch_characters_on_watch_id"
  end

  create_table "watches", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.decimal "price"
    t.integer "inventory_quantity"
    t.string "strap_type"
    t.string "color"
    t.string "display"
    t.boolean "illuminated"
    t.boolean "logo_featured"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "version_featured"
    t.string "movement"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "addresses", "payment_infos"
  add_foreign_key "addresses", "user_profiles"
  add_foreign_key "cart_items", "carts"
  add_foreign_key "cart_items", "watches"
  add_foreign_key "carts", "user_profiles"
  add_foreign_key "contest_submissions", "contests"
  add_foreign_key "contest_submissions", "user_profiles"
  add_foreign_key "favorites", "user_profiles"
  add_foreign_key "favorites", "watches"
  add_foreign_key "order_items", "orders"
  add_foreign_key "order_items", "watches"
  add_foreign_key "orders", "addresses"
  add_foreign_key "orders", "payment_infos"
  add_foreign_key "orders", "user_profiles"
  add_foreign_key "payment_infos", "user_profiles"
<<<<<<< HEAD
=======
  add_foreign_key "reviews", "orders"
>>>>>>> 793900a50c98ea0f73f0a464610ea32056a1b453
  add_foreign_key "reviews", "user_profiles"
  add_foreign_key "reviews", "watches"
  add_foreign_key "user_profiles", "users"
  add_foreign_key "watch_characters", "characters"
  add_foreign_key "watch_characters", "watches"
end
