class Order < ApplicationRecord
  # Associations
  belongs_to :user
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items
  has_many :payments, dependent: :destroy

  # Validations
  validates :total_amount, presence: true, numericality: { greater_than_or_equal_to: 0 }

  # Enums
  enum :status, { pending: 0, confirmed: 1, processing: 2, shipped: 3, delivered: 4, cancelled: 5, refunded: 6 }

  # Callbacks
  before_save :calculate_total_amount
  before_save :set_default_status

  # Money configuration
  monetize :total_amount_cents, as: :total_amount

  # Methods
  def add_product(product, quantity = 1)
    order_item = order_items.detect { |item| item.product_id == product.id }
    if order_item
      order_item.update(quantity: order_item.quantity + quantity)
    else
      order_items.create(product: product, quantity: quantity, unit_price: product.price)
    end
    calculate_total_amount
  end

  def remove_product(product)
    order_item = order_items.detect { |item| item.product_id == product.id }
    order_items.destroy(order_item) if order_item
    calculate_total_amount
  end

  def total_items
    order_items.sum(:quantity)
  end

  def can_be_cancelled?
    pending? || confirmed?
  end

  def can_be_refunded?
    delivered?
  end

  private

  def calculate_total_amount
    self.total_amount = order_items.sum { |item| item.unit_price * item.quantity }
  end

  def set_default_status
    self.status ||= :pending
  end
end
