class Api::UsersController < ApplicationController
  before_action :authenticate_user!

    def show
        render json: UserSerializer.from_record(current_user), status: :ok
    end

  # GET /users
  def index
    @users = User.with_attached_picture.all
    render json: UserSerializer.from_collection(@users), status: :ok
  end

  # POST /users
  def create
    @user = User.new(user_params)
    if @user.save
        @user.attachment_changes.delete('picture')
        @user.reload

        render json: UserSerializer.from_record(@user), status: :created
    else
        render json: @user.errors, status: :unprocessable_entity
    end
  end

  def user_params
    params.require(:user).permit(:firstname, :lastname, :picture, :email, :admin, :password)
  end
end
