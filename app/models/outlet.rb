class Outlet < ApplicationRecord
  has_many :fees
  has_many :charges, through: :fees
end
