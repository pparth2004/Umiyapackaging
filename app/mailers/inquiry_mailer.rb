class InquiryMailer < ApplicationMailer
  default from: -> { SiteConfig.mailer_from }

  def business_notification(inquiry)
    @inquiry = inquiry
    mail(
      to: SiteConfig.inquiry_to_email,
      reply_to: @inquiry.email,
      subject: "New Packaging Inquiry: #{@inquiry.product} — #{@inquiry.name}"
    )
  end

  def customer_acknowledgment(inquiry)
    @inquiry = inquiry
    mail(
      to: @inquiry.email,
      reply_to: SiteConfig.inquiry_to_email,
      subject: "We received your inquiry — #{SiteConfig::COMPANY_NAME}"
    )
  end
end
