source 'https://rubygems.org'
git_source(:github) { |repo| 'https://github.com/#{repo}.git' }

ruby "3.3.0"

gem 'rails', '~> 7'
gem 'pg'
gem 'puma'
gem 'puma_worker_killer'
gem 'sass-rails', '>= 6'
gem 'terser'
gem 'coffee-rails'
gem 'turbolinks'
gem 'jbuilder', '~> 2.5'
gem 'dotenv-rails'

# Use Redis adapter to run Action Cable in production
# gem 'redis'

# Caching
gem 'dalli'
gem 'connection_pool'

# Use ActiveModel has_secure_password
# gem 'bcrypt', '~> 3.1.7'

# Use ActiveStorage variant
gem 'mini_magick'

# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', '>= 1.4.2', require: false

gem 'simple_form'
gem 'country_select', '~> 3.1', require: 'country_select_without_sort_alphabetical'
gem 'font-awesome-rails'
gem 'autoprefixer-rails'
gem 'bootstrap', '~> 4.2'
gem 'cancancan'
gem 'cocoon'
gem 'httparty'
gem 'local_time', "~> 2.1.0"
gem 'image_processing', '~> 1.2'
gem 'jquery-ui-rails'
gem 'acts_as_list'
gem 'premailer-rails'
gem 'delayed_job_active_record'
gem 'importmap-rails'
gem 'stimulus-rails'

gem 'aws-sdk-s3', require: false

# Authentication
gem 'omniauth-auth0', '~> 2.2'
gem 'omniauth-rails_csrf_protection', '~> 0.1'

# Error logging
gem 'bugsnag'

# Auto Linking
gem 'rinku'

# Pagination
gem 'will_paginate'

# Embedding
gem 'ruby-oembed'

# PDF generation and manipulation
gem 'pdfkit'

gem 'flipper'
gem 'flipper-active_record'
gem 'flipper-ui'

group :production do
  gem 'newrelic_rpm'
end

group :development, :test do
  gem 'wkhtmltopdf-binary', '~> 0.12.6.5'
  gem 'byebug', platforms: [:mri, :mingw, :x64_mingw]
end

group :development do
  gem 'letter_opener'
  gem 'web-console', '>= 3.3.0'
  gem "listen", "~> 3.2"
end

group :test do
  gem 'rspec-rails', '~> 6.0'
  gem 'capybara', '>= 2.15', '< 4.0'
  gem 'selenium-webdriver'
  gem 'webdrivers'
  gem 'factory_bot_rails'
  gem 'ffaker'
  gem 'shoulda-matchers', '~> 5.0'
  gem 'database_cleaner-active_record'
  gem 'rspec_junit_formatter' # For CI test reporting
end

gem 'pry-rails', group: [:development, :test]

gem 'tzinfo-data', platforms: [:mingw, :mswin, :x64_mingw, :jruby]
