require 'rails_helper'

RSpec.describe "products/show", type: :view do
  let(:product) { create(:product) }
  let(:user) { create(:user) }
  
  before do 
    view.extend(Authentication)
    assign(:product, product)
    allow(Current).to receive(:user).and_return(user)
    allow(view).to receive(:authenticated?).and_return(true)
  end

  it "renders the description of the product" do 
    render
    expect(rendered).to have_content(product.description.to_plain_text)
  end


  it "renders the title of the product" do
    render
    expect(rendered).to have_content(product.name)
  end

  it "renders the inventory of the product" do
    render
    expect(rendered).to have_text(product.inventory_count)
  end

end 