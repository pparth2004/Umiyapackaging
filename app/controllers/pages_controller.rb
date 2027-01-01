class PagesController < ApplicationController
  def home
    @featured_products = Product.all
  end

  def about
  end

  def infrastructure
  end

  def quality
  end

  def contact
  end

  def sitemap
    @base_url = SiteConfig.site_url
    @products = Product.all
    @static_paths = [
      { path: root_path, priority: "1.0", changefreq: "weekly" },
      { path: about_path, priority: "0.8", changefreq: "monthly" },
      { path: products_path, priority: "0.9", changefreq: "weekly" },
      { path: infrastructure_path, priority: "0.8", changefreq: "monthly" },
      { path: quality_path, priority: "0.8", changefreq: "monthly" },
      { path: inquiry_path, priority: "0.9", changefreq: "monthly" },
      { path: contact_path, priority: "0.8", changefreq: "monthly" }
    ]

    respond_to do |format|
      format.xml
    end
  end
end
