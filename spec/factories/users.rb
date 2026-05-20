FactoryBot.define do
  factory :user do
    first_name { "Cameron" }
    last_name { "Rocco" }

    sequence(:email_address) { |n| "user#{n}@example.com" }

    password { "password" }
    password_confirmation { "password" }

    trait :admin do
      admin { true }
      # You can even override other fields for admins if you want
    end
  end
end
