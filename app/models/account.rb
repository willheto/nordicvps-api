class Account < ApplicationRecord
    validates :email, presence: true, uniqueness: true
    validates :first_name, presence: true
    validates :last_name, presence: true
    validates :phone, presence: true
    validates :email, format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email" }
    validates :password, presence: true, length: { minimum: 6 }, on: :create

    has_secure_password

  def as_json(options = {})
    super(options.merge(except: [ :password_digest ]))
  end
end
