FactoryBot.define do
  factory :product do
    title { "MyString" }
    description { "MyText" }
    price { "9.99" }
    status { 1 }
    user { nil }
    category { nil }
    slug { "MyString" }
  end
end
