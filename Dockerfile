# Используем официальный образ Ruby
FROM ruby:3.2.2-slim

# Устанавливаем системные зависимости
RUN apt-get update -qq && apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    git \
    curl \
    postgresql-client \
    && rm -rf /var/lib/apt/lists/*

# Устанавливаем рабочую директорию
WORKDIR /app

# Копируем Gemfile и устанавливаем зависимости
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Копируем код приложения
COPY . .

# Открываем порт
EXPOSE 3000

# Команда по умолчанию
CMD ["bundle", "exec", "puma", "-C", "config/puma.rb"]