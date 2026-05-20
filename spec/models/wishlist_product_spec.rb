require 'rails_helper'

RSpec.describe WishlistProduct, type: :model do
  context "given a wishlist product exists" do
    describe "validations" do
      it { should validate_uniqueness_of(:product_id).scoped_to(:wishlist_id) }
    end
    describe "associations" do
      # subject { create(:wishlist_product) }

      it { should belong_to(:product).counter_cache(:wishlists_count) }
      it { should belong_to(:wishlist).counter_cache(:products_count) }
    end
  end
end
