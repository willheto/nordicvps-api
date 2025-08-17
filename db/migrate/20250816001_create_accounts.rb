class CreateAccounts < ActiveRecord::Migration[8.0]
  def change
    create_table :accounts do |t|
      t.string :email, null: false
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :phone, null: false
      t.string :company, default: "", null: false
      t.string :street_address, default: "", null: false
      t.string :postal_code, default: "", null: false
      t.string :city, default: "", null: false
      t.string :password_digest, null: false
      t.timestamps
    end
  end
end
