require "sidekiq/api"

class Alarm < ApplicationRecord

  def schedule!
    job = TriggerAlarmJob
            .set(wait_until: time)
            .perform_later(id)

    update!(sidekiq_job_id: job.provider_job_id)
    Rails.logger.info "Scheduling alarm: #{name} for #{time}"
  end

  def reschedule!
    cancel_scheduled_job!
    schedule!
  end

  private

  def cancel_scheduled_job!
    return if sidekiq_job_id.blank?

    scheduled = Sidekiq::ScheduledSet.new

    job = scheduled.find { |j| j.jid == sidekiq_job_id }
    job&.delete

    update!(sidekiq_job_id: nil)
  end
end
