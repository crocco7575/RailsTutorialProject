Capybara.server = :puma, { Silent: true }

Capybara.register_driver :seleniarm do |app|
  options = Selenium::WebDriver::Chrome::Options.new
  options.add_argument('--no-sandbox')
  options.add_argument('--disable-dev-shm-usage')
  options.add_argument('--window-size=1280,800')

  Capybara::Selenium::Driver.new(
    app,
    browser: :remote,
    url: ENV.fetch('SELENIUM_REMOTE_URL', 'http://selenium:4444/wd/hub'), # http://selenium:4444/wd/hub
    options: options
  )
end
