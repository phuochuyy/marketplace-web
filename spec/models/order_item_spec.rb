RSpec.describe OrderItem, type: :model do
  it "requires a positive quantity and unit price" do
    expect(build(:order_item, quantity: 0)).not_to be_valid
    expect(build(:order_item, unit_price: 0)).not_to be_valid
  end

  it "multiplies the unit price by the quantity" do
    item = build(:order_item, unit_price: 2.5, quantity: 3)
    expect(item.total_price).to eq(Money.new(750, "USD"))
    expect(item.total_price_cents).to eq(750)
  end
end
