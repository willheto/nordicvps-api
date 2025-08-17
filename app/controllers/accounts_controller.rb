class AccountsController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_user!, only: [ :show, :update ]
  before_action :set_account, only: %i[ show update ]

  def show
    render json: @account
  end

  # POST /accounts
  def create
    @account = Account.new(account_params)

    if @account.save
      render json: @account, status: :created, location: @account
    else
      render json: @account.errors, status: :unprocessable_entity
    end
  end

  def update
    if @account.update(account_params)
      render json: @account
    else
      render json: @account.errors, status: :unprocessable_entity
    end
  end

  private
    def set_account
      @account = Account.find(params.expect(:id))
    end

    def account_params
      params.expect(account: [ :email, :first_name, :last_name, :phone, :company, :street_address, :postal_code, :city, :password ])
    end
end
