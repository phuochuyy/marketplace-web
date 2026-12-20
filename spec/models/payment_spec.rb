RSpec.describe Payment, type: :model do
  it "requires a unique transaction id" do
    create(:payment, transaction_id: "TXN-1")
    expect(build(:payment, transaction_id: "TXN-1")).not_to be_valid
  end

  it "requires a positive amount" do
    expect(build(:payment, amount: 0)).not_to be_valid
  end

  it "requires a payment method" do
    expect(build(:payment, payment_method: nil)).not_to be_valid
  end

  it "keeps the payment method after saving" do
    payment = create(:payment, payment_method: :bank_transfer)
    expect(payment.reload).to be_bank_transfer
  end

  it "defaults the status to pending" do
    expect(create(:payment, status: nil).reload).to be_pending
  end

  it "is successful and refundable once completed" do
    payment = build(:payment, status: :completed)
    expect(payment).to be_successful
    expect(payment).to be_can_be_refunded
  end

  describe "#failed?" do
    it "is true for failed and cancelled payments" do
      expect(build(:payment, status: :failed)).to be_failed
      expect(build(:payment, status: :cancelled)).to be_failed
    end

    it "is false for completed payments" do
      expect(build(:payment, status: :completed)).not_to be_failed
    end
  end
end
