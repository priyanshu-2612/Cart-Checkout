class Tag < ApplicationRecord
  belongs_to :charge
  has_many :menu_tag_junctions
  has_many :items, through: :menu_tag_junctions
end
