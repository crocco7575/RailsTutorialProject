require 'rails_helper'

RSpec.describe "store/products/new", type: :view do
  let (:product) { create(:product) }
  let(:user) { create(:user) }
  before do
    view.extend(Authentication)
    assign(:product, product)
    allow(Current).to receive(:user).and_return(user)
    allow(view).to receive(:authenticated?).and_return(true)
  end

  it "renders the form partial" do
    render
    expect(rendered).to have_rendered(partial: "store/products/_form")
  end

  it "renders the cancel link" do
    render
    expect(rendered).to have_link("Cancel", href: store_products_path)
  end

  

end