class InquiriesController < ApplicationController
  rate_limit to: 5,
             within: 3.minutes,
             only: :create,
             with: -> { redirect_to inquiry_path, alert: "Too many inquiry submissions from your connection. Please wait a few minutes and try again." }

  def new
    @inquiry = Inquiry.new(product: params[:product].presence)
    @product_options = Product.names + [ "Custom Packaging Requirement" ]
  end

  def create
    # Honeypot spam check: legitimate users never fill the hidden "website" field.
    if params[:website].present?
      Rails.logger.info("[Inquiry] Honeypot triggered from IP #{request.remote_ip}")
      redirect_to inquiry_path, notice: "Thank you for your inquiry. Our team will get back to you shortly."
      return
    end

    @inquiry = Inquiry.new(inquiry_params)
    @product_options = Product.names + [ "Custom Packaging Requirement" ]

    if @inquiry.save
      deliver_inquiry_emails(@inquiry)
      redirect_to inquiry_path, notice: "Thank you, #{@inquiry.name}! Your inquiry has been received. Our team will respond shortly."
    else
      flash.now[:alert] = "Please review the highlighted fields and try again."
      render :new, status: :unprocessable_entity
    end
  end

  private

  def inquiry_params
    params.require(:inquiry).permit(
      :name,
      :company_name,
      :mobile,
      :email,
      :product,
      :quantity,
      :message
    )
  end

  def deliver_inquiry_emails(inquiry)
    InquiryMailer.business_notification(inquiry).deliver_now
    InquiryMailer.customer_acknowledgment(inquiry).deliver_now
  rescue StandardError => e
    raise if Rails.env.test?

    Rails.logger.error("[InquiryMailer] Delivery failed for inquiry ##{inquiry.id}: #{e.class}: #{e.message}")
  end
end
