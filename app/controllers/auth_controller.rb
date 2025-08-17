class AuthController < ApplicationController
  def login
    @account = Account.find_by(email: params["email"])

    if @account&.authenticate(params[:password])
      # Generate a JWT token
      token = generate_jwt(@account.id)

      # Return the account details and the token
      render json: { account: @account, token: token }, status: :ok
    else
      # Return error if authentication fails
      render json: { error: "Invalid email or password" }, status: :unauthorized
    end
  end

  private

  def generate_jwt(account_id)
    payload = { account_id: account_id }
    JWT.encode(payload, Rails.application.credentials.secret_key_base, "HS256")
  end
end
