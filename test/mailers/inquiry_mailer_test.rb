require "test_helper"

class InquiryMailerTest < ActionMailer::TestCase
  setup do
    @inquiry = Inquiry.create!(
      name: "Meera Shah",
      company_name: "Shah Industries",
      mobile: "+91 98765 11223",
      email: "meera@shahindustries.example",
      product: "Die Cut Boxes",
      quantity: "1,500 units",
      message: "Looking for custom printed die cut mailer boxes for electronics."
    )
  end

  test "business_notification contains full inquiry details" do
    email = InquiryMailer.business_notification(@inquiry)

    assert_emails 1 do
      email.deliver_now
    end

    assert_equal [ SiteConfig.inquiry_to_email ], email.to
    assert_equal [ "meera@shahindustries.example" ], email.reply_to
    assert_includes email.subject, "Die Cut Boxes"
    assert_includes email.body.encoded, "Meera Shah"
    assert_includes email.body.encoded, "Shah Industries"
    assert_includes email.body.encoded, "+91 98765 11223"
    assert_includes email.body.encoded, "1,500 units"
  end

  test "customer_acknowledgment confirms receipt to submitter" do
    email = InquiryMailer.customer_acknowledgment(@inquiry)

    assert_emails 1 do
      email.deliver_now
    end

    assert_equal [ "meera@shahindustries.example" ], email.to
    assert_includes email.subject, SiteConfig::COMPANY_NAME
    assert_includes email.body.encoded, "Meera Shah"
    assert_includes email.body.encoded, "Die Cut Boxes"
  end
end
