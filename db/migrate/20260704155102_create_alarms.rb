class CreateAlarms < ActiveRecord::Migration[8.0]
  def change
    create_table "alarms", force: :cascade do |t|
      t.string "name"
      t.datetime "time"
      t.boolean "repeats", default: false
      t.string "frequency"
      t.integer "interval", default: 1
      t.string "days_of_week", default: [], array: true
      t.date "repeat_until"
      t.datetime "created_at", null: false
      t.datetime "updated_at", null: false
    end
  end
end
