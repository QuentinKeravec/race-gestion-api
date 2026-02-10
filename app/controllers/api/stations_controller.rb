class Api::StationsController < ApplicationController
  before_action :authenticate_user!

  def index
    race = Race.find(params[:race_id])
    stations = race.stations.order(:km_mark)
    render json: stations.map { |s| StationSerializer.from_record(s) }
  end

  def create
    race = Race.find(params[:race_id])

    station = race.stations.new(station_params)

    if station.save
      render json: StationSerializer.from_record(station), status: :created
    else
      render json: { errors: station.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    station = Station.find(params[:id])

    if station.update(station_params)
      render json: StationSerializer.from_record(station), status: :ok
    else
      render json: { errors: station.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    Station.find(params[:id]).destroy
    head :no_content
  end

  private

  def station_params
    params.require(:station).permit(
      :label,
      :km_mark,
      :lat,
      :lng,
      :position,
      :notes,
      station_type_ids: []
    )
  end
end
