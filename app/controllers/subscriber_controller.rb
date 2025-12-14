class SubscriberController < ApplicationController
    allow_unauthenticated_access
    before_action :set_product

    def create
        # subscriber_params evaluates to something like: { email: 'someone@domain.com' }
        # We use first_or_create to avoid creating duplicate subscribers for the same product.
        @product.subscribers.where(subscirber_params).first_or_create
        redirect_to @product, notice: "You have successfully subscribed to updates for #{@product.name}."
    end

    private:
        def set_product
            @product = Product.find(params[:product_id])
        end

        def subscriber_params
            params.expect(subscriber: [ :email ])
        end
end
