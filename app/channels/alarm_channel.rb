class AlarmChannel < ApplicationCable::Channel
  def subscribed
    stream_from "alarm"
  end

  def unsubscribed
  end
end
