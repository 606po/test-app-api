# frozen_string_literal: true

module API
  module Entities
    # API::Entities::UserEntity
    class UserEntity < Grape::Entity
      expose :login, documentation: { type: 'string', desc: 'Имя пользователя' }
      expose :email, documentation: { type: 'string', desc: 'Email' }
    end
  end
end
