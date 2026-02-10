class Api::SessionsController < Devise::SessionsController
    respond_to :json

    private

    def respond_with(resource, _opts = {})
        user_data = UserSerializer.from_record(resource)

        render json: { user: user_data }, status: :ok
    end

    def respond_to_on_destroy
        render json: { message: 'Déconnecté avec succès.' }, status: :ok
    end
end
