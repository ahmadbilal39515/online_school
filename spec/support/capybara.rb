# frozen_string_literal: true

require 'capybara/rails'
require 'capybara/rspec'

# Configure Capybara
Capybara.configure do |config|
  config.default_max_wait_time = 5
  config.default_normalize_ws = true
  config.automatic_label_click = true
  config.match = :prefer_exact
  config.ignore_hidden_elements = true
  config.visible_text_only = true
  config.server = :puma, { Silent: true }
end

# Configure Chrome options for headless testing (when available)
if defined?(Selenium::WebDriver)
  # Fix Chrome version issues by disabling automatic webdriver updates
  Webdrivers.cache_time = 86_400 # 24 hours

  Capybara.register_driver :headless_chrome do |app|
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--headless')
    options.add_argument('--no-sandbox')
    options.add_argument('--disable-dev-shm-usage')
    options.add_argument('--disable-gpu')
    options.add_argument('--remote-debugging-port=9222')
    options.add_argument('--window-size=1400,1400')
    options.add_argument('--disable-web-security')
    options.add_argument('--allow-running-insecure-content')

    Capybara::Selenium::Driver.new(app, browser: :chrome, options: options)
  end
end

# Set default drivers
Capybara.default_driver = :rack_test
Capybara.javascript_driver = :headless_chrome

# Custom helper methods for Capybara tests
module CapybaraHelpers
  def sign_in_user(user)
    set_mock_auth(user)
    visit '/auth/oauth2/callback'
  end

  def wait_for_ajax
    return unless javascript_driver?

    Timeout.timeout(Capybara.default_max_wait_time) do
      loop until page.evaluate_script('jQuery.active').zero?
    end
  rescue StandardError
    # jQuery might not be loaded or not using JS driver
  end

  def accept_confirm_dialog(&block)
    if javascript_driver?
      page.accept_confirm(&block)
    else
      # rack_test doesn't support JavaScript dialogs
      yield
    end
  end

  def dismiss_confirm_dialog(&block)
    if javascript_driver?
      page.dismiss_confirm(&block)
    else
      # rack_test doesn't support JavaScript dialogs
      yield
    end
  end

  private

  def javascript_driver?
    Capybara.current_driver != :rack_test
  end

  def set_mock_auth(user)
    OmniAuth.config.mock_auth[:auth0] = OmniAuth::AuthHash.new({ 'uid' => user.auth0_uid })
  end
end

RSpec.configure do |config|
  config.include CapybaraHelpers, type: :system
end
