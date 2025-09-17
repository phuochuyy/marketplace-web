class DigitalFile < ApplicationRecord
  # Associations
  belongs_to :product

  # Validations
  validates :file_name, presence: true
  validates :file_path, presence: true
  validates :file_size, presence: true, numericality: { greater_than: 0 }
  validates :file_type, presence: true

  # Callbacks
  before_validation :set_file_info

  # Methods
  def file_extension
    File.extname(file_name).downcase
  end

  def file_size_mb
    (file_size / 1024.0 / 1024.0).round(2)
  end

  def downloadable?
    file_path.present? && File.exist?(file_path)
  end

  def image?
    %w[.jpg .jpeg .png .gif .bmp .webp].include?(file_extension)
  end

  def document?
    %w[.pdf .doc .docx .txt .rtf].include?(file_extension)
  end

  def archive?
    %w[.zip .rar .7z .tar .gz].include?(file_extension)
  end

  private

  def set_file_info
    if file_name.present?
      self.file_type = file_extension
    end
  end
end
