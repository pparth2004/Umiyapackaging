class Inquiry < ApplicationRecord
  normalizes :name, :mobile, :product, :message, with: ->(value) { value.strip }
  normalizes :email, with: ->(value) { value.strip.downcase }
  normalizes :company_name, :quantity, with: ->(value) { value.strip.presence }

  validates :name, presence: true, length: { minimum: 2, maximum: 120 }
  validates :company_name, length: { maximum: 150 }, allow_blank: true
  validates :mobile,
            presence: true,
            length: { minimum: 7, maximum: 30 },
            format: {
              with: /\A[+\d][\d\s\-()]{6,29}\z/,
              message: "must be a valid phone or mobile number"
            }
  validates :email,
            presence: true,
            length: { maximum: 150 },
            format: {
              with: URI::MailTo::EMAIL_REGEXP,
              message: "must be a valid email address"
            }
  validates :product, presence: true, length: { maximum: 150 }
  validates :quantity, length: { maximum: 100 }, allow_blank: true
  validates :message, presence: true, length: { minimum: 10, maximum: 3000 }
  validate :mobile_has_enough_digits

  private

  def mobile_has_enough_digits
    return if mobile.blank?

    digits = mobile.gsub(/\D/, "")
    if digits.length < 7 || digits.length > 15
      errors.add(:mobile, "must contain between 7 and 15 digits")
    end
  end
end
