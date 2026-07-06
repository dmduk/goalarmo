require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module Goalarmo
  class Application < Rails::Application
    config.load_defaults 8.0

    config.time_zone = "London"
    config.active_record.default_timezone = :utc

    config.active_job.queue_adapter = :sidekiq

    config.generators do |g|
      g.template_engine :slim
      g.test_framework :rspec,
        fixtures: true,
        view_specs: false,
        helper_specs: false,
        routing_specs: false,
        request_specs: false,
        controller_specs: true
    end
  end
end
