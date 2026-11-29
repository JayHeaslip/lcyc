require "test_helper"
Selenium::WebDriver.logger.level = :debug
Selenium::WebDriver.logger.output = "log/selenium.log"

Capybara.register_driver :chrome_157 do |app|
  options = Selenium::WebDriver::Chrome::Options.new
  options.binary = "/home/jay/.cache/selenium/chrome/linux64/157.0.8103.78/chrome"
  options.add_argument("--headless=new")
  options.add_argument("--no-sandbox")
  options.add_argument("--disable-dev-shm-usage")
  options.add_argument("--window-size=1400,1400")

  service = Selenium::WebDriver::Service.chrome(
    path: "/home/jay/.cache/selenium/chromedriver/linux64/157.0.8103.78/chromedriver"
  )

  Capybara::Selenium::Driver.new(app, browser: :chrome, options: options, service: service)
end

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :chrome_157
end
