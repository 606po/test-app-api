# frozen_string_literal: true

# CreateUsersUsers
class CreateUsersUsers < ActiveRecord::Migration[7.1]
  def change
    create_table :users_users do |t|
      t.string :login, null: false, limit: 42, index: { unique: true }
      t.string :email, null: false, limit: 50, index: { unique: true }

      t.timestamps
    end

    add_check_constraint :users_users, 'char_length(login) >= 3', name: 'name_length_check'
  end
end
