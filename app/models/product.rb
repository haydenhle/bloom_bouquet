class Product < ApplicationRecord
    belongs_to :category

    has_many :reviews, dependent: :destroy
    has_many :favorites, dependent: :destroy

    validates :name,
        presence: true

    validates :price,
        numericality: {
            greater_than_or_equal_to: 0
        }

    validates :stock,
        numericality: {
            greater_than_or_equal_to: 0
        }
end