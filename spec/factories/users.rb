FactoryBot.define do
  factory :user do
    sequence(:name) { |n| "User #{n}" }
    sequence(:queue_position) { |n| n }
    skip_count { 0 }

    trait :with_skip do
      skip_count { 1 }
    end

    trait :with_two_skips do
      skip_count { 2 }
    end
  end
end
