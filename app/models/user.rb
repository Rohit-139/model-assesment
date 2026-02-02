class User < ApplicationRecord
    has_one :cart, dependent: :destroy
    has_many :orders
    has_many :address
    has_many :wishlists

    after_create :create_cart

    validates :purchase_points, numericality: { greater_than_or_equal_to: 0 }

    private

    def create_cart
        Cart.create(user: self)
    end
end
