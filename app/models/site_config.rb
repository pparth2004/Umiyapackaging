# Static read-only configuration for Shree Umiya Packaging.
# Mail addresses and canonical site URL are configurable via ENV.
module SiteConfig
  COMPANY_NAME = "Shree Umiya Packaging"
  ESTABLISHED_YEAR = 2011
  TAGLINE = "Precision Industrial & Custom Packaging Solutions"

  ADDRESS_LINE_1 = "Plot no-505, GIDC"
  ADDRESS_LINE_2 = "Dholka, Rampur"
  CITY_STATE_PIN = "Gujarat 382225"
  FULL_ADDRESS = "#{ADDRESS_LINE_1}, #{ADDRESS_LINE_2}, #{CITY_STATE_PIN}".freeze

  PHONE_PRIMARY = "+91 97148 41234"
  PHONE_SECONDARY = "+91 85115 48554"
  PHONE_PRIMARY_HREF = "tel:+919714841234"
  PHONE_SECONDARY_HREF = "tel:+918511548554"

  PUBLIC_EMAIL = "info@shreeumiyapackaging.com"
  BUSINESS_HOURS = "Mon – Sat: 9:30 AM – 6:30 PM IST (Placeholder — confirm hours)"

  def self.inquiry_to_email
    ENV.fetch("INQUIRY_TO_EMAIL", PUBLIC_EMAIL)
  end

  def self.mailer_from
    ENV.fetch("MAILER_FROM", "no-reply@shreeumiyapackaging.com")
  end

  def self.site_url
    ENV.fetch("SITE_URL", "https://shreeumiyapackaging.com").chomp("/")
  end
end
