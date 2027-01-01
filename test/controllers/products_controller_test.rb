require "test_helper"

class ProductsControllerTest < ActionDispatch::IntegrationTest
  test "renders product catalog index" do
    get products_url
    assert_response :success
    assert_select ".product-card", count: 6
  end

  test "filters products by category" do
    get products_url(category: "Printed Retail")
    assert_response :success
    assert_select ".product-card", count: 1
    assert_match "Duplex Boxes", response.body
  end

  test "renders product details page for valid slug" do
    get product_url("corrugated-boxes")
    assert_response :success
    assert_select "h1", "Corrugated Boxes"
    assert_match "Key Features", response.body
    assert_match "Common Applications", response.body
  end

  test "returns 404 for unknown product slug" do
    get product_url("non-existent-box")
    assert_response :not_found
  end
end
