RSpec.describe Order, type: :model do
  let(:order) { create(:order) }
  let(:ebook) { create(:product, price: 10) }
  let(:course) { create(:product, price: 25.5) }

  it "defaults the status to pending" do
    expect(create(:order, status: nil).reload).to be_pending
  end

  it "has a zero total without items" do
    expect(order.reload.total_amount).to eq(Money.new(0, "USD"))
  end

  describe "#add_product" do
    it "adds a line at the product price" do
      order.add_product(ebook, 2)
      item = order.order_items.find_by(product: ebook)
      expect(item.quantity).to eq(2)
      expect(item.unit_price).to eq(ebook.price)
    end

    it "increases the quantity when the product is already in the order" do
      order.add_product(ebook)
      order.add_product(ebook, 2)
      expect(order.order_items.count).to eq(1)
      expect(order.total_items).to eq(3)
    end

    it "updates the total" do
      order.add_product(ebook, 2)
      order.add_product(course)
      expect(order.total_amount).to eq(Money.new(4550, "USD"))
    end

    it "counts the new quantity in the total" do
      order.add_product(ebook)
      order.add_product(ebook, 2)
      expect(order.total_amount).to eq(Money.new(3000, "USD"))
    end

    it "keeps the total when the order is saved" do
      order.add_product(ebook, 2)
      order.save!
      expect(order.reload.total_amount).to eq(Money.new(2000, "USD"))
    end
  end

  describe "#remove_product" do
    it "removes the line and updates the total" do
      order.add_product(ebook)
      order.add_product(course)
      order.remove_product(ebook)
      expect(order.products).to contain_exactly(course)
      expect(order.total_amount).to eq(course.price)
    end
  end

  it "can be cancelled only while pending or confirmed" do
    expect(build(:order, status: :pending)).to be_can_be_cancelled
    expect(build(:order, status: :confirmed)).to be_can_be_cancelled
    expect(build(:order, status: :shipped)).not_to be_can_be_cancelled
  end

  it "can be refunded only once delivered" do
    expect(build(:order, status: :delivered)).to be_can_be_refunded
    expect(build(:order, status: :pending)).not_to be_can_be_refunded
  end
end
