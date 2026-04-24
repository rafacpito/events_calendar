FactoryBot.define do
  factory :turn do
    association :user
    turn_type { "normal" }
    chosen_at { Time.current }

    trait :override do
      turn_type { "override" }
    end

    trait :skipped do
      turn_type { "skipped" }
    end
  end
end
