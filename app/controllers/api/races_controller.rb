class Api::RacesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_race, only: [:route, :update, :destroy]

  # GET /races
  def index
    races =
      if current_user.admin?
        Race.order(created_at: :desc)
      else
        current_user.races.order(created_at: :desc)
      end

    render json: RaceSerializer.from_collection(races), status: :ok
  end

  # POST /races
  def create
    race = Race.new(race_params)

    if race.save
      render json: RaceSerializer.from_record(race), status: :created
    else
      render json: { errors: race.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def race_params
    params.require(:race).permit(:label, :total_km, :starts_at, :ends_at, :people_nb, :event_id, :route_geometry)
  end

  # PUT/PATCH /races/{id}/route
  def route
    if @race.update(route_geometry: params[:route_geometry])
      render json: RaceSerializer.from_record(@race), status: :ok
    else
      render json: { errors: @race.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /races/:id
  def update
    if @race.update(race_params)
        render json: RaceSerializer.from_record(@race), status: :ok
    else
        render json: { errors: @race.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /races/:id
  def destroy
    @race.destroy!
    head :no_content
  end

  private

  def set_race
    @race =
    if current_user.admin?
      Race.find(params[:id])
    else
      current_user.races.find(params[:id])
    end
  end
end
