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

ActiveRecord::Schema[8.0].define(version: 2025_09_06_235858) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "bag_clubs", force: :cascade do |t|
    t.bigint "bag_id", null: false
    t.bigint "club_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["bag_id"], name: "index_bag_clubs_on_bag_id"
    t.index ["club_id"], name: "index_bag_clubs_on_club_id"
  end

  create_table "bags", force: :cascade do |t|
    t.bigint "player_id", null: false
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["player_id"], name: "index_bags_on_player_id"
  end

  create_table "ball_flights", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "club_types", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "clubs", force: :cascade do |t|
    t.string "name", null: false
    t.bigint "club_type_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["club_type_id"], name: "index_clubs_on_club_type_id"
  end

  create_table "contact_types", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "courses", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "hole_recaps", force: :cascade do |t|
    t.bigint "round_id", null: false
    t.bigint "hole_id", null: false
    t.integer "score"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["hole_id"], name: "index_hole_recaps_on_hole_id"
    t.index ["round_id"], name: "index_hole_recaps_on_round_id"
  end

  create_table "holes", force: :cascade do |t|
    t.bigint "course_id", null: false
    t.integer "number", null: false
    t.integer "mens_par", null: false
    t.integer "womens_par", null: false
    t.integer "mens_stroke_index", null: false
    t.integer "womens_stroke_index", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["course_id"], name: "index_holes_on_course_id"
  end

  create_table "launch_directions", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "lie_types", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "mental_focus", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "players", force: :cascade do |t|
    t.string "name", null: false
    t.string "email", null: false
    t.string "password_digest", null: false
    t.boolean "confirmed", default: false
    t.string "confirmation_token"
    t.datetime "last_login_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_players_on_email", unique: true
  end

  create_table "rounds", force: :cascade do |t|
    t.bigint "player_id", null: false
    t.bigint "course_id", null: false
    t.date "played_on", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["course_id"], name: "index_rounds_on_course_id"
    t.index ["player_id"], name: "index_rounds_on_player_id"
  end

  create_table "shot_outcomes", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "shot_ratings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "shot_results", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "shots", force: :cascade do |t|
    t.bigint "hole_recaps_id", null: false
    t.integer "shot_number", null: false
    t.bigint "bag_club_id", null: false
    t.bigint "swing_type_id", null: false
    t.bigint "lie_type_id", null: false
    t.bigint "contact_type_id", null: false
    t.bigint "launch_direction_id", null: false
    t.bigint "ball_flight_id", null: false
    t.bigint "shot_outcome_id", null: false
    t.bigint "shot_result_id", null: false
    t.bigint "mental_focus_id", null: false
    t.bigint "shot_rating_id", null: false
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["bag_club_id"], name: "index_shots_on_bag_club_id"
    t.index ["ball_flight_id"], name: "index_shots_on_ball_flight_id"
    t.index ["contact_type_id"], name: "index_shots_on_contact_type_id"
    t.index ["hole_recaps_id"], name: "index_shots_on_hole_recaps_id"
    t.index ["launch_direction_id"], name: "index_shots_on_launch_direction_id"
    t.index ["lie_type_id"], name: "index_shots_on_lie_type_id"
    t.index ["mental_focus_id"], name: "index_shots_on_mental_focus_id"
    t.index ["shot_outcome_id"], name: "index_shots_on_shot_outcome_id"
    t.index ["shot_rating_id"], name: "index_shots_on_shot_rating_id"
    t.index ["shot_result_id"], name: "index_shots_on_shot_result_id"
    t.index ["swing_type_id"], name: "index_shots_on_swing_type_id"
  end

  create_table "swing_types", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "tee_ratings", force: :cascade do |t|
    t.bigint "course_id", null: false
    t.string "name", null: false
    t.integer "order", null: false
    t.string "gender", null: false
    t.integer "slope", null: false
    t.decimal "rating", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["course_id"], name: "index_tee_ratings_on_course_id"
  end

  create_table "tee_types", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "tees", force: :cascade do |t|
    t.bigint "hole_id", null: false
    t.string "name", null: false
    t.bigint "tee_type_id", null: false
    t.integer "order", null: false
    t.integer "yardage", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["hole_id"], name: "index_tees_on_hole_id"
    t.index ["tee_type_id"], name: "index_tees_on_tee_type_id"
  end

  add_foreign_key "bag_clubs", "bags"
  add_foreign_key "bag_clubs", "clubs"
  add_foreign_key "bags", "players"
  add_foreign_key "clubs", "club_types"
  add_foreign_key "hole_recaps", "holes"
  add_foreign_key "hole_recaps", "rounds"
  add_foreign_key "holes", "courses"
  add_foreign_key "rounds", "courses"
  add_foreign_key "rounds", "players"
  add_foreign_key "shots", "bag_clubs"
  add_foreign_key "shots", "ball_flights"
  add_foreign_key "shots", "contact_types"
  add_foreign_key "shots", "hole_recaps", column: "hole_recaps_id"
  add_foreign_key "shots", "launch_directions"
  add_foreign_key "shots", "lie_types"
  add_foreign_key "shots", "mental_focus", column: "mental_focus_id"
  add_foreign_key "shots", "shot_outcomes"
  add_foreign_key "shots", "shot_ratings"
  add_foreign_key "shots", "shot_results"
  add_foreign_key "shots", "swing_types"
  add_foreign_key "tee_ratings", "courses"
  add_foreign_key "tees", "holes"
  add_foreign_key "tees", "tee_types"
end
