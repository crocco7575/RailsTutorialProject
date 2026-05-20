require 'rails_helper'

describe "Customer Interactions", type: :feature, js: true do
  context 'As a customer' do
    scenario "I can visit the website" do
      visit root_path

      # Adjust this expectation to match something actually on your homepage
      expect(page).to have_content("Hello world")
    end

    scenario 'I can sign up to create an account' do
      expect {
        # visit website
        visit root_path
        # click sign up
        click_link 'Sign Up'
        # fill in form
        fill_in "First name",	with: "Cameron"
        fill_in "Last name",	with: "Rocco"
        fill_in 'Email', with: 'test@example.com'
        fill_in 'Password', with: 'password'
        fill_in 'Password confirmation', with: 'password'
        # submit form
        click_button 'Sign up'
        # expect page to be the home page
        expect(page).to have_content('Hello world')
        # expect the customer to exist in the database
        expect(User.find_by(email_address: "test@example.com")).not_to be_nil
      }.to change { User.count }.by(1)
    end

  context 'As a signed up/signed in customer' do
    # given im a signed in user
    include_context 'signed_in_user'

  context 'And a product exists' do
    include_context 'with product'

    scenario 'I can view a product' do
      visit root_path
      click_link product.name
      expect(page).to have_content('Product 1')
    end

    scenario 'I can add a product to my wishlist' do
      visit root_path
      sleep 5
      click_link product.name
      expect(page).to have_content(product.name)
      click_button 'Add to wishlist'
      expect(page).to have_content("#{product.name} added to wishlist")
    end
  end
end
end
end
