class Fee < ApplicationRecord
  belongs_to :outlet
  belongs_to :charge
  belongs_to :brand

  validates :amount, presence: true
end
