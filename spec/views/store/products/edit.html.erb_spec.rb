require 'rails_helper'

RSpec.describe "store/products/edit", type: :view do
  let(:product) { create(:product) }
  let(:user) { create(:user) }
  
  before do 
    view.extend(Authentication)

    assign(:product, product)
    allow(Current).to receive(:user).and_return(user)
    allow(view).to receive(:authenticated?).and_return(true)
  end
  it "renders a form to edit the product" do
    render
    expect(rendered).to have_selector("form")
  end
  it "renders the description field" do 
    render
    expect(rendered).to have_content("Description")
  end
  it "renders the name field" do
    render
    expect(rendered).to have_content("Name")
  end
  it "renders the inventory field" do
    render
    expect(rendered).to have_content("Inventory count")
  end

  it "renders the image field" do
    render
    expect(rendered).to have_content("Featured image")
  end

  it "renders the submit button" do
    render
    expect(rendered).to have_button("Update Product")
  end
  it "render the navbar" do
    render template: "store/products/edit", layout: "layouts/application"
    expect(rendered).to have_rendered(partial: "layouts/_navbar")
  end
end