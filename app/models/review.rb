class Review < ApplicationRecord
  # Associations
  belongs_to :product
  belongs_to :user

  # Validations
  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :comment, presence: true, length: { minimum: 10, maximum: 1000 }
  validates :user_id, uniqueness: { scope: :product_id, message: "has already reviewed this product" }

  # Scopes
  scope :approved, -> { where(approved: true) }
  scope :pending, -> { where(approved: false) }
  scope :by_rating, ->(rating) { where(rating: rating) }

  # Callbacks
  before_save :set_default_approved

  # Methods
  def approved?
    approved
  end

  def pending?
    !approved
  end

  def star_rating
    "★" * rating + "☆" * (5 - rating)
  end

  private

  def set_default_approved
    self.approved ||= false
  end
end
