class Product < ApplicationRecord
  # Associations
  belongs_to :user
  belongs_to :category
  has_many :digital_files, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_many :order_items, dependent: :destroy
  has_many :orders, through: :order_items

  # Validations
  validates :title, presence: true, length: { minimum: 3, maximum: 255 }
  validates :description, presence: true, length: { minimum: 10 }
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :slug, presence: true, uniqueness: true

  # Enums
  enum :status, { draft: 0, published: 1, archived: 2, suspended: 3 }

  # Callbacks
  before_validation :generate_slug, on: :create
  before_save :set_default_status

  # Scopes
  scope :published_products, -> { where(status: :published) }
  scope :by_category, ->(category_id) { where(category_id: category_id) }
  scope :by_user, ->(user_id) { where(user_id: user_id) }
  scope :search_by_title, ->(query) { where("title ILIKE ?", "%#{query}%") }

  # Money configuration
  monetize :price_cents, as: :price

  # Methods
  def average_rating
    return 0 if reviews.empty?
    reviews.average(:rating).round(1)
  end

  def total_reviews
    reviews.count
  end

  def seller
    user
  end

  def digital_files?
    digital_files.any?
  end

  def main_file
    digital_files.first
  end

  private

  def generate_slug
    self.slug = title.parameterize if title.present? && slug.blank?
  end

  def set_default_status
    self.status ||= :draft
  end
end
