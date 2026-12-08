source "https://rubygems.org"
ruby "3.4.8"
gem "psych", "~> 5.4"

gem "rails", "~> 8.1.1"
gem "google-cloud-storage"
# enable SSO from drupal
gem "jwt"

# used to generate labels
gem "prawn"

# action text images
# dreamhost doesn't have vips, use imagemagick
gem "image_processing", "~>2.0"
gem "mini_magick"
# for user password
gem "bcrypt", "~> 3.1.22"

# for dreamhost
gem "mysql2"

gem "puma"
# Bundle and transpile JavaScript [https://github.com/rails/jsbundling-rails]
gem "jsbundling-rails"

# Hotwire"s SPA-like page accelerator [https://turbo.hotwired.dev]
gem "turbo-rails"

# Hotwire"s modest JavaScript framework [https://stimulus.hotwired.dev]
gem "stimulus-rails"

# Bundle and process CSS [https://github.com/rails/cssbundling-rails]
gem "cssbundling-rails"

gem "bootsnap", require: false

# for QB interface
gem "qbo_api", "~>3.0"
gem "rack-oauth2"
gem "rack", ">= 3.1.18"

gem "matrix"
gem "csv"

gem "propshaft"

group :development, :test do
  # Call "byebug" anywhere in the code to stop execution and get a debugger console
  gem "byebug", platforms: [ :mri ]
  # Adds support for Capybara system testing and selenium driver
  gem "capybara", "~> 3.26"
  gem "selenium-webdriver"
  gem "simplecov"
  gem "standard"
  gem "minitest"
  gem "minitest-mock"
  gem "rubocop-rails"
  gem "rubocop-capybara"
  gem "rubocop-rails-omakase"
  gem "rails-controller-testing"
  gem "debug"
end

group :development do
  # Access an IRB console on exception pages or by using <%= console %> anywhere in the code.
  gem "web-console", ">= 3.3.0"
  gem "listen"
  # Spring speeds up development by keeping your application running in the background. Read more: https://github.com/rails/spring
  gem "spring"
  gem "spring-watcher-listen"
  gem "capistrano", "~> 3.10", require: false
  gem "capistrano-rails", "~> 1.3", require: false
  gem "capistrano-passenger"
  gem "ed25519", "~> 1.2"
  gem "bcrypt_pbkdf", "~> 1.0"
end

gem "solid_queue", "~> 1.3"

gem "mission_control-jobs", "~> 1.1"
