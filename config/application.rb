require_relative 'boot'

require 'rails/all'

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module JourneyTracker
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 7.0
    config.exceptions_app = self.routes
    config.active_job.queue_adapter = :delayed_job

    config.active_support.key_generator_hash_digest_class = OpenSSL::Digest::SHA1
    # Rails 7 doesn't automatically use the secret_key_base defined in credentials
    config.secret_key_base = credentials.secret_key_base

    # Fixes "Submitting HTML containing an iframe in a form and displaying it."
    # Read more at: https://github.com/rails/rails/issues/12313
    config.action_dispatch.default_headers = {
      'X-XSS-Protection' => '0;'
    }

    config.active_storage.variant_processor = :mini_magick
  end
end
