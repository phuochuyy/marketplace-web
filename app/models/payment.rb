class Payment < ApplicationRecord
  # Associations
  belongs_to :order

  # Validations
  validates :payment_method, presence: true
  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :transaction_id, presence: true, uniqueness: true

  # Enums
  enum :status, { pending: 0, completed: 1, failed: 2, refunded: 3, cancelled: 4 }
  # payment_method is a string column, so the enum stores the names
  enum :payment_method, { credit_card: "credit_card", bank_transfer: "bank_transfer",
                          digital_wallet: "digital_wallet", cryptocurrency: "cryptocurrency" }

  # Money configuration
  monetize :amount_cents, as: :amount

  # Callbacks
  before_save :set_default_status

  # Methods
  def successful?
    completed?
  end

  # Overrides the enum predicate: a cancelled payment also counts as failed
  def failed?
    super || cancelled?
  end

  def can_be_refunded?
    completed?
  end

  private

  def set_default_status
    self.status ||= :pending
  end
end
