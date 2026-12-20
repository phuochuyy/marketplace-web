FactoryBot.define do
  factory :payment do
    order
    payment_method { :credit_card }
    amount { 19.99 }
    status { :pending }
    sequence(:transaction_id) { |n| "TXN-#{n}" }
  end
end
