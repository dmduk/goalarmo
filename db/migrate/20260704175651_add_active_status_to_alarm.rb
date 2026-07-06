class AddActiveStatusToAlarm < ActiveRecord::Migration[8.0]
  def change
    add_column :alarms, :active, :boolean
  end
end
