class ProductsController < ApplicationController

    before_action :set_product,
                  only: [:show, :edit, :update, :destroy]

    def index
        @products = Product.all
        if params[:q].present?
            @products = @products.where(
                "name LIKE ?",
                "%#{params[:q]}%"
            )
        end
        if params[:category_id].present?
            @products = @products.where(
                category_id: params[:category_id]
            )
        end
        @categories = Category.order(:name)
    end

    def show
    end

    def new
        @product = Product.new
    end

    def create
        @product = Product.new(product_params)

        if @product.save
            redirect_to @product,
                        notice: "Product created successfully."
        else
            render :new,
                   status: :unprocessable_entity
        end
    end

    def edit
    end

    def update
        if @product.update(product_params)
            redirect_to @product,
                        notice: "Product updated successfully."
        else
            render :edit,
                   status: :unprocessable_entity
        end
    end

    def destroy
        @product.destroy

        redirect_to products_path,
                    notice: "Product deleted."
    end

    private

    def set_product
        @product = Product.find(params[:id])
    end

    def product_params
        params.require(:product).permit(
            :name,
            :description,
            :price,
            :stock,
            :image_url,
            :category_id
        )
    end

end