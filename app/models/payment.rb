class Payment < ApplicationRecord
  # Associations
  belongs_to :order

  # Validations
  validates :payment_method, presence: true
  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :transaction_id, presence: true, uniqueness: true

  # Enums
  enum :status, { pending: 0, completed: 1, failed: 2, refunded: 3, cancelled: 4 }
  enum :payment_method, { credit_card: 0, bank_transfer: 1, digital_wallet: 2, cryptocurrency: 3 }

  # Money configuration
  monetize :amount_cents, as: :amount

  # Callbacks
  before_save :set_default_status

  # Methods
  def successful?
    completed?
  end

  def failed?
    failed? || cancelled?
  end

  def can_be_refunded?
    completed?
  end

  private

  def set_default_status
    self.status ||= :pending
  end
end
