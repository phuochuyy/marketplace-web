FactoryBot.define do
  factory :review do
    product
    user
    rating { 4 }
    comment { "Clear, well organised and worth the price." }
  end
end
