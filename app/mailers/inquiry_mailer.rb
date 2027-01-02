class InquiryMailer < ApplicationMailer
  default from: -> { SiteConfig.mailer_from }

  def business_notification(inquiry)
    @inquiry = inquiry
    attach_logo
    mail(
      to: SiteConfig.inquiry_to_email,
      reply_to: @inquiry.email,
      subject: "New Packaging Inquiry: #{@inquiry.product} — #{@inquiry.name}"
    )
  end

  def customer_acknowledgment(inquiry)
    @inquiry = inquiry
    attach_logo
    mail(
      to: @inquiry.email,
      reply_to: SiteConfig.inquiry_to_email,
      subject: "We received your inquiry — #{SiteConfig::COMPANY_NAME}"
    )
  end

  private

  def attach_logo
    logo_path = Rails.root.join("app/assets/images/logo-email.png")
    attachments.inline["logo.png"] = {
      mime_type: "image/png",
      content: File.binread(logo_path)
    } if File.exist?(logo_path)
  end
end
