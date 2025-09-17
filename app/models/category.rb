class Category < ApplicationRecord
  # Associations
  has_many :products, dependent: :destroy
  has_many :subcategories, class_name: "Category", foreign_key: "parent_id", dependent: :destroy
  belongs_to :parent, class_name: "Category", optional: true

  # Validations
  validates :name, presence: true, uniqueness: true
  validates :slug, presence: true, uniqueness: true

  # Enums
  enum :status, { inactive: 0, active: 1 }

  # Callbacks
  before_validation :generate_slug, on: :create
  before_save :set_default_status

  # Scopes
  scope :root_categories, -> { where(parent_id: nil) }
  scope :active_categories, -> { where(status: :active) }

  # Methods
  def root?
    parent_id.nil?
  end

  def subcategory?
    !root?
  end

  def full_path
    return name if root?
    "#{parent.full_path} > #{name}"
  end

  private

  def generate_slug
    self.slug = name.parameterize if name.present? && slug.blank?
  end

  def set_default_status
    self.status ||= :active
  end
end
