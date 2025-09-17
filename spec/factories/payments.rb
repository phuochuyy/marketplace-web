FactoryBot.define do
  factory :payment do
    order { nil }
    payment_method { "MyString" }
    amount { "9.99" }
    status { 1 }
    transaction_id { "MyString" }
  end
end
