# frozen_string_literal: true

source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '3.2.2'

# Основные гемы
gem 'bootsnap', require: false  # Ускорение загрузки
gem 'pg', '~> 1.5'              # PostgreSQL адаптер
gem 'puma', '~> 6.4'            # Веб-сервер
gem 'rails', '~> 7.1.0'
gem 'redis', '~> 5.0'           # Redis клиент

# Для API
gem 'jbuilder', '~> 2.11'       # JSON шаблоны
gem 'rack-cors'                 # CORS поддержка

# Grape API
gem 'grape', '~> 2.0'
gem 'grape-entity', '~> 1.0' # Сериализация объектов

# Swagger документация
gem 'grape-swagger', '~> 2.0'        # Генерация Swagger-спецификации
gem 'grape-swagger-entity', '~> 0.5' # Интеграция с grape-entity

# Для разработки и тестов
group :development, :test do
  gem 'debug', platforms: %i[mri windows]
  gem 'dotenv-rails' # Загрузка .env файлов
  gem 'factory_bot_rails'
  gem 'rspec-rails', '~> 6.0'
end

group :development do
  gem 'rubocop', require: false
  gem 'rubocop-factory_bot', require: false
  gem 'rubocop-rails', require: false
  gem 'rubocop-rspec', require: false
end
