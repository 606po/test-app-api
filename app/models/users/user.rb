# frozen_string_literal: true

module Users
  # User
  class User < ApplicationRecord
    # Валидации обязательности
    validates :login, presence: true, uniqueness: true
    validates :email, presence: true, uniqueness: true
  end
end
