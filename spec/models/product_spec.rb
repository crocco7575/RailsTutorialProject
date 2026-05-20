require 'rails_helper'

RSpec.describe Product, type: :model do
  context "given a proudct exists" do
    describe "validations" do
      subject { create(:product) }
      it { should validate_presence_of(:name) }
      it { should validate_uniqueness_of(:name) }
      it { should validate_presence_of(:inventory_count) }
      # it {should validate_presence_of(:description)}
      it { should validate_numericality_of(:inventory_count).is_greater_than_or_equal_to(0) }
      # testing choice: not every product needs to have a featured image, so we don't validate presence of it. --- IGNORE ---
    end
    describe "associations" do
      subject { create(:product) }
      it { should have_many(:wishlist_products).dependent(:destroy) }
      it { should have_many(:wishlists).through(:wishlist_products) }
    end
end
end
