# frozen_string_literal: true

module API
  # API::Base
  class Base < Grape::API
    format :json
    prefix :api

    rescue_from ActiveRecord::RecordNotFound do |e|
      error!({ error: 'Record not found', message: e.message }, 404)
    end

    rescue_from ActiveRecord::RecordInvalid do |e|
      error!({ error: 'Validation failed', message: e.record.errors.full_messages }, 422)
    end

    rescue_from Grape::Exceptions::ValidationErrors do |e|
      error!({ error: 'Validation failed', message: e.message }, 400)
    end

    rescue_from :all do |e|
      Rails.logger.error "#{e.class}: #{e.message}\n#{e.backtrace.join("\n")}"
      error!({ error: 'Internal server error', message: e.message }, 500)
    end

    mount V1::Base
  end
end
