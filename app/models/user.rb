class User < ApplicationRecord
    has_one :cart, dependent: :destroy
    has_many :orders
    has_many :addresses
    has_one :wishlist

    after_create :create_cart

    validates :purchase_points, numericality: { greater_than_or_equal_to: 0 }
    validates :name, :email, presence: true
    validates :email, uniqueness: true

    private

    def create_cart
        Cart.create(user: self)
        Wishlist.create(user: self,name: 'mywishlist')
    end
end
