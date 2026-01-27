class Fee < ApplicationRecord
  belongs_to :outlet
  belongs_to :charge

  validates :amount, presence: true
end
