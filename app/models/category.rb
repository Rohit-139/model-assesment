class Category < ApplicationRecord
    has_many :products
    has_many :sub_category

    validates :name, presence: true
end
