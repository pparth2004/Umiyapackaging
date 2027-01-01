require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "renders home page with SEO tags and product categories" do
    get root_url
    assert_response :success
    assert_select "h1", /Engineered Packaging/
    assert_select "title", "Industrial & Custom Packaging Manufacturer in Dholka, Gujarat | Shree Umiya Packaging"
    refute_match "&amp;amp;", response.body
    assert_select "meta[name='description']"
    assert_select "meta[property='og:title']"
    assert_select ".product-card", count: 6
  end

  test "renders about page" do
    get about_url
    assert_response :success
    assert_select "h1", "About Shree Umiya Packaging"
  end

  test "renders infrastructure page" do
    get infrastructure_url
    assert_response :success
    assert_select "h1", "Infrastructure"
  end

  test "renders quality page" do
    get quality_url
    assert_response :success
    assert_select "h1", "Quality Assurance"
  end

  test "renders contact page with verified details" do
    get contact_url
    assert_response :success
    assert_select "h1", "Contact Us"
    assert_match SiteConfig::PHONE_PRIMARY, response.body
    assert_match SiteConfig::PUBLIC_EMAIL, response.body
  end

  test "renders xml sitemap including product detail URLs" do
    get sitemap_url
    assert_response :success
    assert_equal "application/xml", response.media_type
    assert_match "/products/corrugated-boxes", response.body
    assert_match "/inquiry", response.body
  end
end
