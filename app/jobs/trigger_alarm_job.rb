class TriggerAlarmJob < ApplicationJob
  queue_as :default

  def perform(alarm_id)
    alarm = Alarm.find_by(id: alarm_id)
    return unless alarm
    return unless alarm.active?
    
    ActionCable.server.broadcast(
      "alarm",
      { 
        message: alarm.name,
        alarm_id: alarm.id
      }
    )

    Rails.logger.info "🔔 Alarm fired: #{alarm.name}"
    alarm.update(active: false)
  end
end
