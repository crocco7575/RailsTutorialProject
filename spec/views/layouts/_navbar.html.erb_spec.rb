require 'rails_helper'

RSpec.describe "layouts/_navbar", type: :view do

  it 'shows home, signup, and login links' do 
    render 
  end

  context 'when not authenticated' do
    it ' does not show store settings link'
  end
  
  context 'when authenticated' do
    it 'shows store settings link'
  end
end