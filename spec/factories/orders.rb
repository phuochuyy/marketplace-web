FactoryBot.define do
  factory :order do
    user
    total_amount { 0 }
  end
end
