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

ActiveRecord::Schema[8.0].define(version: 2025_10_22_174433) do
  create_table "analysis_reports", force: :cascade do |t|
    t.string "report_type"
    t.text "result_json"
    t.integer "scale_id", null: false
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["scale_id"], name: "index_analysis_reports_on_scale_id"
    t.index ["user_id"], name: "index_analysis_reports_on_user_id"
  end

  create_table "responses", force: :cascade do |t|
    t.string "participant_code"
    t.text "answers"
    t.datetime "submitted_at"
    t.integer "survey_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["survey_id"], name: "index_responses_on_survey_id"
  end

  create_table "scales", force: :cascade do |t|
    t.string "title"
    t.text "description"
    t.string "version"
    t.string "doi_code"
    t.string "status"
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_scales_on_user_id"
  end

  create_table "surveys", force: :cascade do |t|
    t.string "title"
    t.string "distribution_mode"
    t.integer "participant_count"
    t.integer "user_id", null: false
    t.integer "scale_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["scale_id"], name: "index_surveys_on_scale_id"
    t.index ["user_id"], name: "index_surveys_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "name"
    t.string "email"
    t.string "role"
    t.integer "credits"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "analysis_reports", "scales"
  add_foreign_key "analysis_reports", "users"
  add_foreign_key "responses", "surveys"
  add_foreign_key "scales", "users"
  add_foreign_key "surveys", "scales"
  add_foreign_key "surveys", "users"
end
