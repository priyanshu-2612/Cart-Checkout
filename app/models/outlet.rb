class Outlet < ApplicationRecord
  has_many :fees
  has_many :charges, through: :fees
  has_many :brand_outlet_junctions
  has_many :brands, through: :brand_outlet_junctions # same as has_and_belongs_to_many
end
