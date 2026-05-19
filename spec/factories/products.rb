FactoryBot.define do
  factory :product do
    sequence(:name) { |n| "Product #{n}" }
    inventory_count { 10 }
    description { "This is a great product!" }
  end
end
