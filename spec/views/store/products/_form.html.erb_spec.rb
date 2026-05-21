require 'rails_helper'
Rspec.describe "store/products/_form", type: :view do
  let(:product) { create(:product) }
  let(:user) { create(:user) }

  before do
    view.extend(Authentication)
    assign(:product, product)
    allow(Current).to receive(:user).and_return(user)
    allow(view).to receive(:authenticated?).and_return(true)
  end

  it "renders the name field" do
    render
    expect(rendered).to have_content(product.name)
  end
  it "renders the description field" do
    render
    expect(rendered).to have_content(product.description.to_plain_text)
  end
  it "renders the inventory field" do
    render
    expect(rendered).to have_text("Inventory count")
  end
end
