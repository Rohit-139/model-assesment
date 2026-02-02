class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy
  has_and_belongs_to_many :addresses
  belongs_to :address

  after_update :process_order

  private

  def process_order
    total_cost = order_items.sum { |item| item.price * item.quantity }

    if user.purchase_points < total_cost
    raise "Not enough points! You need #{total_cost} points, but you only have #{user.purchase_points}."
    end

    ActiveRecord::Base.transaction do
      order_items.each do |item|
        product = item.product

        product.update!(quantity: product.quantity - item.quantity)
      end

      user.update!(purchase_points: user.purchase_points - total_cost)
      cart = user.cart
      cart.cart_items.destroy_all
    end
  end

end
