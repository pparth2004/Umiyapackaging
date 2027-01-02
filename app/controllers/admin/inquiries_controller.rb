module Admin
  class InquiriesController < BaseController
    before_action :set_inquiry, only: %i[show destroy]

    def index
      @query = params[:q].to_s.strip
      scope = Inquiry.order(created_at: :desc)

      if @query.present?
        pattern = "%#{Inquiry.sanitize_sql_like(@query)}%"
        scope = scope.where(
          "name LIKE :q OR email LIKE :q OR company_name LIKE :q OR product LIKE :q OR mobile LIKE :q OR message LIKE :q",
          q: pattern
        )
      end

      @inquiries = scope
      @total_count = Inquiry.count
      @today_count = Inquiry.where("created_at >= ?", Time.current.beginning_of_day).count
      @week_count = Inquiry.where("created_at >= ?", 7.days.ago.beginning_of_day).count
    end

    def show
    end

    def destroy
      @inquiry.destroy
      redirect_to admin_inquiries_path, notice: "Inquiry from #{@inquiry.name} was deleted."
    end

    private

    def set_inquiry
      @inquiry = Inquiry.find(params[:id])
    end
  end
end
