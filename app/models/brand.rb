class Brand < ApplicationRecord
  has_many :brand_outlet_junctions
  has_many :outlets, through: :brand_outlet_junctions
  has_many :fees
  has_many :items
end
