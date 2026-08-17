# README

Запуск всех сервисов
docker-compose up -d

Остановка сервисов
docker-compose down

Остановка с удалением volumes
docker-compose down -v

Пересборка образов
docker-compose up -d --build

Просмотр логов
docker-compose logs -f web

Вход в контейнер
docker-compose exec api bash

Запуск Rails консоли
docker-compose exec api rails c

Запуск тестов
docker-compose exec api rspec

Миграции
docker-compose exec api rails db:migrate

Создание миграции
docker-compose exec api rails g migration AddNameToUsers name:string

Создание модели
docker-compose exec api rails g model User name:string email:string