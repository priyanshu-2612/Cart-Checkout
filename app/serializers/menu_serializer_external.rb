class MenuSerializerExternal < ActiveModel::Serializer
  attributes :id, :name, :price, :discounted_cost, :brand_id
end