class SchedulesController < ApplicationController
  def index
    @schedules = Schedule.order(:start_date)
  end
end