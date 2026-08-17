# frozen_string_literal: true

FactoryBot.define do
  factory :users_user, class: 'Users::User' do
    login { 'MyString' }
    email { 'MyString' }
  end
end
