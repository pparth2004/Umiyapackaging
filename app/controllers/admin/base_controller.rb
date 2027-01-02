require "digest"

module Admin
  class BaseController < ApplicationController
    layout "admin"

    before_action :set_no_index_header
    before_action :require_admin_auth

    private

    def set_no_index_header
      response.set_header("X-Robots-Tag", "noindex, nofollow")
    end

    def require_admin_auth
      expected_user = ENV["ADMIN_USERNAME"].to_s
      expected_pass = ENV["ADMIN_PASSWORD"].to_s

      if expected_user.blank? || expected_pass.blank?
        render plain: "Admin panel is not configured. Set ADMIN_USERNAME and ADMIN_PASSWORD environment variables.",
               status: :service_unavailable
        return
      end

      authenticate_or_request_with_http_basic("Shree Umiya Packaging Admin") do |username, password|
        user_match = ActiveSupport::SecurityUtils.secure_compare(
          Digest::SHA256.hexdigest(username.to_s),
          Digest::SHA256.hexdigest(expected_user)
        )
        pass_match = ActiveSupport::SecurityUtils.secure_compare(
          Digest::SHA256.hexdigest(password.to_s),
          Digest::SHA256.hexdigest(expected_pass)
        )
        user_match & pass_match
      end
    end
  end
end
