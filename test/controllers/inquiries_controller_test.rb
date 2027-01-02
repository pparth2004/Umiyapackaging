require "test_helper"

class InquiriesControllerTest < ActionDispatch::IntegrationTest
  include ActionMailer::TestHelper

  test "renders inquiry form and prefills product query param" do
    get inquiry_url(product: "Duplex Boxes")
    assert_response :success
    assert_select "h1", "Request a Quote"
    assert_select "option[selected='selected'][value='Duplex Boxes']"
  end

  test "creates inquiry and sends only customer acknowledgment email" do
    assert_difference("Inquiry.count", 1) do
      assert_emails 1 do
        post inquiry_url, params: {
          website: "",
          inquiry: {
            name: "Kiran Desai",
            company_name: "Desai Logistics",
            mobile: "+91 98250 12345",
            email: "kiran@desailogistics.example",
            product: "Corrugated Boxes",
            quantity: "5,000 boxes",
            message: "We need 5-ply heavy-duty export cartons every month."
          }
        }
      end
    end

    assert_equal [ "kiran@desailogistics.example" ], ActionMailer::Base.deliveries.last.to
    assert_redirected_to inquiry_url
    follow_redirect!
    assert_select ".flash--success"
  end

  test "renders errors with 422 when inquiry is invalid" do
    assert_no_difference("Inquiry.count") do
      assert_emails 0 do
        post inquiry_url, params: {
          inquiry: {
            name: "",
            mobile: "123",
            email: "bad",
            product: "",
            message: "hi"
          }
        }
      end
    end

    assert_response :unprocessable_entity
    assert_select ".form-errors"
  end

  test "silently ignores honeypot spam submissions" do
    assert_no_difference("Inquiry.count") do
      assert_emails 0 do
        post inquiry_url, params: {
          website: "http://spam.example",
          inquiry: {
            name: "Spam Bot",
            mobile: "+91 98250 12345",
            email: "bot@spam.example",
            product: "Corrugated Boxes",
            message: "Buy cheap links right now from our website."
          }
        }
      end
    end

    assert_redirected_to inquiry_url
  end
end
