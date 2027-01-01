xml.instruct! :xml, version: "1.0", encoding: "UTF-8"
xml.urlset xmlns: "http://www.sitemaps.org/schemas/sitemap/0.9" do
  @static_paths.each do |entry|
    xml.url do
      xml.loc "#{@base_url}#{entry[:path]}"
      xml.changefreq entry[:changefreq]
      xml.priority entry[:priority]
    end
  end

  @products.each do |product|
    xml.url do
      xml.loc "#{@base_url}#{product_path(product.slug)}"
      xml.changefreq "monthly"
      xml.priority "0.8"
    end
  end
end
