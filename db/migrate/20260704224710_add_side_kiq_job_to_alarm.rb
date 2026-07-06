class AddSideKiqJobToAlarm < ActiveRecord::Migration[8.0]
  def change
    add_column :alarms, :sidekiq_job_id, :string
  end
end
