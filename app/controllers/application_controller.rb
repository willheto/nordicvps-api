class ApplicationController < ActionController::API
  def authenticate_user!
    begin
    token = request.headers["Authorization"]&.split(" ")&.last

    if token.nil? || !valid_token?(token)
      render json: { error: "Unauthorized" }, status: :unauthorized
      return
    end

    decoded_token = JWT.decode(token, Rails.application.credentials.secret_key_base, true, { algorithm: "HS256" })
    @current_user = Account.find(decoded_token.first["account_id"])

    rescue JWT::DecodeError
      render json: { error: "Unauthorized" }, status: :unauthorized
    end
  end

  def authorize_user!
    unless @current_user.id == params[:id].to_i
      render json: { error: "Unauthorized" }, status: :forbidden
    end
  end

  private

  def valid_token?(token)
    true
  end
end
