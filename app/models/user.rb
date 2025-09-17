class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Associations
  has_many :products, dependent: :destroy
  has_many :orders, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_many :order_items, through: :orders

  # Validations
  validates :email, presence: true, uniqueness: true
  validates :first_name, presence: true
  validates :last_name, presence: true

  # Enums
  enum :role, { customer: 0, seller: 1, admin: 2 }

  # Callbacks
  before_save :set_default_role

  # Methods
  def full_name
    "#{first_name} #{last_name}"
  end

  def seller?
    role == "seller" || role == "admin"
  end

  private

  def set_default_role
    self.role ||= :customer
  end
end
