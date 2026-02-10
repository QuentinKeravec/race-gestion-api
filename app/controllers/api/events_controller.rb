class Api::EventsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event, only: [:destroy, :update]

  # GET /events
  def index
    events =
      if current_user.admin?
        Event.order(created_at: :desc)
      else
        current_user.events.order(created_at: :desc)
      end

    render json: EventSerializer.from_collection(events), status: :ok
  end

  # GET events/:id/races
  def races
    event = Event.find(params[:id])
    races = event.races.order(:starts_at)
    render json: races.map { |r| RaceSerializer.from_record(r) }, status: :ok
  end

  # POST /events
  def create
    event = Event.new(event_params)

    if event.save
      render json: EventSerializer.from_record(event), status: :created
    else
      render json: { errors: event.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /events/:id
  def update
    if @event.update(event_params)
        render json: EventSerializer.from_record(@event), status: :ok
    else
        render json: { errors: @event.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /events/:id
  def destroy
    @event.destroy!
    head :no_content
  end

  def event_params
    params.require(:event).permit(:label, :city, :archived, :starts_at, :ends_at)
  end

  private

  def set_event
    @event =
    if current_user.admin?
      Event.find(params[:id])
    else
      current_user.events.find(params[:id])
    end
  end
end
