require 'rails_helper'


RSpec.describe "store/products/show", type: :view do
  let(:product) { create(:product) }
  let(:user) { create(:user) }
  
  before do 
    view.extend(Authentication)
    assign(:product, product)
    allow(Current).to receive(:user).and_return(user)
    allow(view).to receive(:authenticated?).and_return(true)
  end
  it "renders a link to item in storefront" do 
    render
    expect(rendered).to have_link("View in Storefront", href: product_path(product.id))
  end

end