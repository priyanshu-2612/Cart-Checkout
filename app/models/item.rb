class Item < ApplicationRecord
  has_many :item_tag_junctions
  has_many :tags, through: :item_tag_junctions
  has_many :charges, through: :tags
  belongs_to :brand
end
