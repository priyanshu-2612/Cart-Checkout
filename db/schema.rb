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

ActiveRecord::Schema[8.1].define(version: 2026_01_27_090418) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "brand_outlet_junctions", force: :cascade do |t|
    t.integer "brand_id"
    t.datetime "created_at", null: false
    t.integer "outlet_id"
    t.datetime "updated_at", null: false
    t.index ["brand_id", "outlet_id"], name: "index_brand_outlet_junctions_on_brand_id_and_outlet_id", unique: true
  end

  create_table "brands", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "is_active"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "charges", force: :cascade do |t|
    t.decimal "amount", precision: 8, scale: 2
    t.datetime "created_at", null: false
    t.string "evaluation_type"
    t.boolean "is_active"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "fees", force: :cascade do |t|
    t.decimal "amount", precision: 8, scale: 2
    t.integer "brand_id"
    t.string "charge_id"
    t.datetime "created_at", null: false
    t.integer "outlet_id"
    t.datetime "updated_at", null: false
    t.index ["brand_id", "outlet_id", "charge_id"], name: "index_fees_on_brand_id_and_outlet_id_and_charge_id", unique: true
  end

  create_table "item_tag_junctions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "item_id"
    t.integer "tag_id"
    t.datetime "updated_at", null: false
    t.index ["item_id", "tag_id"], name: "index_item_tag_junctions_on_item_id_and_tag_id", unique: true
  end

  create_table "items", force: :cascade do |t|
    t.integer "brand_id"
    t.datetime "created_at", null: false
    t.float "discounted_cost"
    t.boolean "is_active"
    t.string "name"
    t.float "price"
    t.integer "quantity"
    t.datetime "updated_at", null: false
  end

  create_table "outlets", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "is_active"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "tags", force: :cascade do |t|
    t.integer "charge_id"
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end
end
