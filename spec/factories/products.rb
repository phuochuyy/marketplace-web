FactoryBot.define do
  factory :product do
    sequence(:title) { |n| "Product #{n}" }
    description { "A downloadable digital product." }
    price { 19.99 }
    status { :published }
    association :user, factory: [ :user, :seller ]
    category
  end
end
