require "simplecov"
SimpleCov.start "rails"
require File.expand_path("../../config/environment", __FILE__)
require "rails/test_help"
require "minitest/mock"

JWT.configuration.decode.enforce_hmac_key_length = true

if ENV["COVERAGE"]
  SimpleCov.start do
    add_filter "/test/"
    add_filter "/config/"
    add_filter "/lib/"
    add_filter "/vendor/"

    add_group "Controllers", "app/controllers"
    add_group "Models", "app/models"
    add_group "Helpers", "app/helpers"
    add_group "Mailers", "app/mailers"
    add_group "Views", "app/views"
  end
end

class ActiveSupport::TestCase
  # Setup all fixtures in test/fixtures/*.yml for all tests in alphabetical order.
  fixtures :all
  # Add more helper methods to be used by all tests here...
  def current_user
    if session[:current_active_session_id].present?
      ActiveSession.find_by(id: session[:current_active_session_id])&.user
    else
      cookies[:remember_token].present?
      ActiveSession.find_by(remember_token: cookies[:remember_token])&.user
    end
  end

  def login(user, remember_user: nil)
    post login_path, params: {
      email: user.email,
      password: user.password,
      remember_me: (remember_user == true) ? 1 : 0
    }
  end

  def sso_login_as(user, return_to: root_path)
    secret = Rails.application.credentials.rails_sso_secret

    token = JWT.encode(
      {
        email: user.email,
        name: "#{user.firstname} #{user.lastname}",
        return_to: return_to,
        exp: 5.minutes.from_now.to_i
      },
      secret,
      "HS256"
    )

    get sso_login_path, params: { token: token }
  end

  def logout
    session.delete(:current_active_session_id)
  end
end

class ActionDispatch::IntegrationTest
  def login_as(user, password)
    post login_url, params: { email: user.email, password: password }
  end

  def logout
    delete logout_path
  end

  def save_and_open_page
    path = Rails.root.join("tmp", "screenshot_#{Time.now.to_i}.html")
    File.write(path, response.body)
    system("xdg-open #{path}") # Opens in default browser (macOS). Use 'xdg-open' for Linux.
  end
end
