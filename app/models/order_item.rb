class OrderItem < ApplicationRecord
  # Associations
  belongs_to :order
  belongs_to :product

  # Validations
  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :unit_price, presence: true, numericality: { greater_than: 0 }

  # Money configuration
  monetize :unit_price_cents, as: :unit_price

  # Methods
  def total_price
    unit_price * quantity
  end

  def total_price_cents
    unit_price_cents * quantity
  end
end
