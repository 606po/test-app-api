# frozen_string_literal: true

module API
  module V1
    # API::V1::Base
    class Base < Grape::API
      version 'v1', using: :path

      mount Users

      # Swagger документация
      add_swagger_documentation(
        api_version: 'v1',
        base_path: '/api',
        hide_documentation_path: true,
        mount_path: '/swagger_doc',
        info: {
          title: 'My API',
          description: 'Документация для моего API',
          contact_name: 'Developer',
          contact_email: 'dev@example.com'
        },
        security_definitions: {
          api_key: {
            type: 'apiKey',
            name: 'Authorization',
            in: 'header'
          }
        }
      )
    end
  end
end
