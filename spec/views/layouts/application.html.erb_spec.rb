require 'rails_helper'

RSpec.describe "layouts/application", type: :view do
  let(:user) { create(:user) }
  
  before do 
    view.extend(Authentication)
    allow(Current).to receive(:user).and_return(user)
    allow(view).to receive(:authenticated?).and_return(true)
  end


  it "renders the navbar" do
    render
    expect(rendered).to have_rendered(partial: "layouts/_navbar")
  end
end 