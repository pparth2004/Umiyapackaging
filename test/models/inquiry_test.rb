require "test_helper"

class InquiryTest < ActiveSupport::TestCase
  def valid_attributes(overrides = {})
    {
      name: "Rajesh Patel",
      company_name: "Apex Engineering",
      mobile: "+91 98765 43210",
      email: "Rajesh@Example.com",
      product: "Corrugated Boxes",
      quantity: "2,000 boxes",
      message: "Need 5-ply brown corrugated boxes of size 18x12x10 inches."
    }.merge(overrides)
  end

  test "is valid with all required attributes" do
    inquiry = Inquiry.new(valid_attributes)
    assert inquiry.valid?, inquiry.errors.full_messages.join(", ")
  end

  test "normalizes email and strips whitespace" do
    inquiry = Inquiry.new(valid_attributes(name: "  Rajesh Patel  ", email: "  USER@EXAMPLE.COM  ", company_name: "   "))
    assert inquiry.valid?
    assert_equal "Rajesh Patel", inquiry.name
    assert_equal "user@example.com", inquiry.email
    assert_nil inquiry.company_name
  end

  test "requires name, mobile, email, product, and message" do
    inquiry = Inquiry.new
    assert_not inquiry.valid?
    assert inquiry.errors[:name].any?
    assert inquiry.errors[:mobile].any?
    assert inquiry.errors[:email].any?
    assert inquiry.errors[:product].any?
    assert inquiry.errors[:message].any?
  end

  test "rejects invalid email addresses" do
    inquiry = Inquiry.new(valid_attributes(email: "not-an-email"))
    assert_not inquiry.valid?
    assert inquiry.errors[:email].any?
  end

  test "rejects invalid mobile numbers" do
    assert_not Inquiry.new(valid_attributes(mobile: "abc12345")).valid?
    assert_not Inquiry.new(valid_attributes(mobile: "12345")).valid?
    assert_not Inquiry.new(valid_attributes(mobile: "123456789012345678")).valid?
  end

  test "requires message of at least 10 characters" do
    inquiry = Inquiry.new(valid_attributes(message: "Too short"))
    assert_not inquiry.valid?
    assert inquiry.errors[:message].any?
  end
end
