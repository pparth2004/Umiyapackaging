class ProductsController < ApplicationController
  def index
    @selected_category = params[:category].presence || "All"
    @categories = [ "All" ] + Product::CATEGORIES
    @products = Product.by_category(@selected_category)
  end

  def show
    @product = Product.find(params[:slug])
    return render_not_found if @product.nil?

    @related_products = Product.all.reject { |p| p.slug == @product.slug }.first(3)
  end

  private

  def render_not_found
    render file: Rails.public_path.join("404.html"), status: :not_found, layout: false
  end
end
