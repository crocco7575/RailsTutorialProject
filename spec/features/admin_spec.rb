require 'rails_helper'
describe "Admin Interactions", type: :feature, js: true do
  context 'As an signed in admin' do
    include_context 'signed_in_admin'

    scenario "I can visit the Store settings" do
      visit root_path
      click_link 'Settings'
      expect(page).to have_content("Store Settings")
    end

    scenario "I can view new product form" do
      visit store_products_path
      click_link 'New product'
      expect(page).to have_content("Name")
    end

    scenario "I can create a new product" do
      expect {
        visit new_store_product_path
        fill_in 'Name', with: 'Test Product'
        fill_in_trix_editor 'product_description', with: 'This is a test product.'
        fill_in 'Inventory count', with: '5'
        click_button 'Create Product'
        expect(page).to have_content('Product was successfully created.')
      }.to change { Product.count }.by(1)
    end

    scenario "I can destroy an existing product" do
      product = create(:product)
        visit store_products_path
        click_link "#{product.name}"

        accept_confirm "Are you sure?" do 
          click_button 'Delete'
        end
        expect(page).to have_content("#{product.name} was successfully removed.")

    end
  end
end
