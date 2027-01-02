require "test_helper"

module Admin
  class InquiriesControllerTest < ActionDispatch::IntegrationTest
    setup do
      @orig_user = ENV["ADMIN_USERNAME"]
      @orig_pass = ENV["ADMIN_PASSWORD"]
      ENV["ADMIN_USERNAME"] = "admin"
      ENV["ADMIN_PASSWORD"] = "secret-test-pass"

      @auth_header = {
        "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("admin", "secret-test-pass")
      }

      @inquiry = Inquiry.create!(
        name: "Ramesh Patel",
        company_name: "Patel Exports",
        mobile: "+91 98250 11223",
        email: "ramesh@patelexports.example",
        product: "Corrugated Boxes",
        quantity: "2,000 boxes",
        message: "Looking for 5-ply printed export cartons."
      )
    end

    teardown do
      ENV["ADMIN_USERNAME"] = @orig_user
      ENV["ADMIN_PASSWORD"] = @orig_pass
    end

    test "returns 503 when admin credentials are not configured" do
      ENV.delete("ADMIN_USERNAME")
      ENV.delete("ADMIN_PASSWORD")

      get admin_root_url
      assert_response :service_unavailable
    end

    test "requires valid HTTP basic authentication" do
      get admin_root_url
      assert_response :unauthorized

      bad_auth = {
        "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("admin", "wrong")
      }
      get admin_root_url, headers: bad_auth
      assert_response :unauthorized
    end

    test "lists inquiries on /admin" do
      get admin_root_url, headers: @auth_header
      assert_response :success
      assert_equal "noindex, nofollow", response.headers["X-Robots-Tag"]
      assert_select "h1", "Inquiries"
      assert_match "Ramesh Patel", response.body
      assert_match "Patel Exports", response.body
    end

    test "filters inquiries by search query" do
      Inquiry.create!(
        name: "Meena Shah",
        mobile: "+91 98250 99887",
        email: "meena@shahfoods.example",
        product: "Mono Cartons",
        message: "Need custom food-grade mono cartons."
      )

      get admin_inquiries_url(q: "Meena"), headers: @auth_header
      assert_response :success
      assert_match "Meena Shah", response.body
      refute_match "Ramesh Patel", response.body
    end

    test "shows inquiry details" do
      get admin_inquiry_url(@inquiry), headers: @auth_header
      assert_response :success
      assert_select "h1", "Ramesh Patel"
      assert_match "Looking for 5-ply printed export cartons.", response.body
    end

    test "deletes an inquiry" do
      assert_difference("Inquiry.count", -1) do
        delete admin_inquiry_url(@inquiry), headers: @auth_header
      end

      assert_redirected_to admin_inquiries_url
    end
  end
end
