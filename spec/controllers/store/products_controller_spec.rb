require 'rails_helper'

RSpec.describe Store::ProductsController, type: :controller do
  let!(:product) { create(:product) }
  let(:user) { create(:user) }
  render_views
  before do
    allow(controller).to receive(:require_authentication)
    allow(controller).to receive(:authenticated?).and_return(true)
    allow(Current).to receive(:user).and_return(user)
    allow(user).to receive(:admin?).and_return(true)
  end

  describe "assigns to product using setter" do
    it "assigns the requested product to @product" do 
      get :show, params: { id: product.id }
      expect(assigns(:product)).to eq(product)
    end
  end


  describe "GET #create" do
   it "saves the new product in the database" do
      expect {
        post :create, params: { product: attributes_for(:product) }
      }.to change {Product.count}.by(1)
    end
    it "redirects to the product show page" do
      post :create, params: { product: attributes_for(:product) }
      expect(response).to redirect_to(store_product_path(Product.last))
    end
  end

  describe "GET #index" do
    it "renders the index template" do
      get :index
      expect(response).to render_template(:index)
    end
    it "assigns all products to @products" do
      get :index
      expect(assigns(:products)).to include(product)
    end
  end

  describe "GET #show" do
    it "renders the show template" do
      get :show, params: { id: product.id }
      expect(response).to render_template(:show)
    end
  end

  describe "GET #edit" do
    it "renders the edit template" do
      get :edit, params: { id: product.id }
      expect(response).to render_template(:edit)
    end
  end

  describe "PATCH #update" do
    it "updates the product in the database" do
      patch :update, params: { id: product.id, product: attributes_for(:product) }
      expect(product.reload.name).to eq(Product.last.name)
    end

    it "redirects to the product show page" do
      patch :update, params: { id: product.id, product: attributes_for(:product) }
      expect(response).to redirect_to(store_product_path(product))
    end
  end

  describe "DELETE #destroy" do
    it "deletes the product from the database" do
      expect {
        delete :destroy, params: { id: product.id }
      }.to change { Product.count }.by(-1)
    end

    it "redirects to the products index page" do
      delete :destroy, params: { id: product.id }
      expect(response).to redirect_to(store_products_path)
    end
  end
end
  

  
  





