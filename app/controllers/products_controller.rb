class ProductsController < ApplicationController

  before_action :set_product, only: %i[ show edit update destroy ]
  def index
    @products = Product.all
  end

  def show
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to @product, notice: "Product was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    @product = Product.find(params[:id])
    if @product.update(product_params)
      redirect_to @product, notice: "Product was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
    redirect_to products_url, notice: "Product was successfully destroyed."
  end

  private
    # This method makes sure that only the 'name' parameter inside the product key is returned.
    # This is a security feature in Rails called Strong Parameters.
    # It helps prevents unwanted or malicious parameters from being used in mass assignment.
    def product_params
      params.expect( product: [ :name, :description, :featured_image, :inventory_count ] )
    end

    def set_product
      @product = Product.find(params[:id])
    end
end
