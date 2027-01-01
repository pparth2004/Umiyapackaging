module ApplicationHelper
  def page_title(title = nil)
    base = SiteConfig::COMPANY_NAME
    return safe_join([ base, SiteConfig::TAGLINE ], " | ") if title.blank?

    safe_join([ title, base ], " | ")
  end

  def meta_description(description = nil)
    description.presence || "Shree Umiya Packaging manufactures corrugated boxes, die cut boxes, duplex boxes, corrugated rolls, corrugated sheets, and mono cartons in Dholka, Gujarat."
  end

  def canonical_url
    "#{SiteConfig.site_url}#{request.path}"
  end

  def nav_link_class(path)
    active =
      if path == root_path
        current_page?(root_path)
      else
        request.path == path || request.path.start_with?("#{path}/")
      end

    active ? "site-nav__link site-nav__link--active" : "site-nav__link"
  end

  def organization_json_ld
    {
      "@context" => "https://schema.org",
      "@type" => "Organization",
      "name" => SiteConfig::COMPANY_NAME,
      "url" => SiteConfig.site_url,
      "logo" => "#{SiteConfig.site_url}/logo.png",
      "foundingDate" => SiteConfig::ESTABLISHED_YEAR.to_s,
      "email" => SiteConfig::PUBLIC_EMAIL,
      "telephone" => SiteConfig::PHONE_PRIMARY,
      "address" => {
        "@type" => "PostalAddress",
        "streetAddress" => "#{SiteConfig::ADDRESS_LINE_1}, #{SiteConfig::ADDRESS_LINE_2}",
        "addressLocality" => "Dholka, Rampur",
        "addressRegion" => "Gujarat",
        "postalCode" => "382225",
        "addressCountry" => "IN"
      }
    }.to_json
  end
end
