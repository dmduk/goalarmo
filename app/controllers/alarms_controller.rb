class AlarmsController < ApplicationController

  def index
    @alarms = Alarm.all
  end

  def new
    @alarm = Alarm.new
  end

  def create
    @alarm = Alarm.new(alarm_params)

    if @alarm.save
      @alarm.schedule!

      redirect_to root_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @alarm = Alarm.find(params[:id])
  end

  def update
    @alarm = Alarm.find(params[:id])

    if @alarm.update(alarm_params)
      @alarm.reschedule!

      redirect_to root_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def alarm_params
    params.require(:alarm).permit(:name, :time, :active)
  end
end
