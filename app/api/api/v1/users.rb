# frozen_string_literal: true

module API
  module V1
    # API::V1::Users
    class Users < Grape::API
      namespace :users, desc: 'Операции с пользователями' do
        # GET /api/v1/users
        desc 'Получить список пользователей',
             success: { model: API::Entities::UserEntity, is_array: true },
             tags: ['users']
        params do
          optional :page, type: Integer, default: 1, desc: 'Номер страницы'
          optional :per_page, type: Integer, default: 20, desc: 'Записей на страницу'
        end
        get do
          users = ::Users::User.all
          present users, with: API::Entities::UserEntity
        end

        # POST /api/v1/users
        desc 'Создать пользователя',
             success: { model: API::Entities::UserEntity },
             tags: ['users']
        params do
          requires :login, type: String, desc: 'Логин', allow_blank: false
          requires :email, type: String, regexp: URI::MailTo::EMAIL_REGEXP, desc: 'Email', allow_blank: false
        end
        post do
          user = ::Users::User.create!(declared(params, include_missing: false))
          present user, with: API::Entities::UserEntity
        end

        params do
          requires :id, type: Integer, desc: 'ID пользователя', allow_blank: false
        end

        namespace :id do
          before { @user = ::Users::User.find(params[:id]) }

          # GET /api/v1/users/:id
          desc 'Получить пользователя по ID',
               success: { model: API::Entities::UserEntity },
               tags: ['users']
          get ':id' do
            present @user, with: API::Entities::UserEntity
          end

          # PUT /api/v1/users/:id
          desc 'Обновить пользователя',
               success: { model: API::Entities::UserEntity },
               tags: ['users']
          params do
            optional :email, allow_blank: false, regexp: URI::MailTo::EMAIL_REGEXP, type: String, desc: 'Email'
          end
          put ':id' do
            @user.update!(declared(params, include_missing: false))
            present @user, with: API::Entities::UserEntity
          end

          # DELETE /api/v1/users/:id
          desc 'Удалить пользователя',
               tags: ['users']
          params do
            requires :id, type: Integer, desc: 'ID пользователя'
          end
          delete ':id' do
            user = @user
            user.destroy!
            { message: 'User deleted successfully' }
          end
        end
      end
    end
  end
end
