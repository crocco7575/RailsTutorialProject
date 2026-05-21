require 'rails_helper'
RSpec.describe SignUpsController, type: :controller do
  render_views
  let(:user) { create(:user) }
  before do
  end
  describe "GET #show" do
    it "renders the sign up page" do
      get :show
      expect(response).to render_template(:show)
    end
  end
  describe "POST #create" do
    it "creates a new user in the database" do
      expect {
        post :create, params: { user: attributes_for(:user) }
      }.to change { User.count }.by(1)
    end
    it "redirects to the sign in page" do
      post :create, params: { user: attributes_for(:user) }
      expect(response).to redirect_to(root_path)
    end
  end
end
