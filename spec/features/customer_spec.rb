require 'rails_helper'

RSpec.describe "Smoke Test", type: :feature, js: true do
  it "successfully visits the root path" do
    visit root_path

    # Adjust this expectation to match something actually on your homepage
    expect(page).to have_content("Welcome") 
    
    # Optional: Take a screenshot to verify the VNC/Selenium connection
    # It will be saved in tmp/screenshots
    take_screenshot
  end
end