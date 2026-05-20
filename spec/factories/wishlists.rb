FactoryBot.define do
  factory :wishlist do
    sequence (:name) { |n| "My Wishlist #{n}" }
    user
  end
end
