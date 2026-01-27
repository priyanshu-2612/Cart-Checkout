# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# REDIS.flushdb

# 100.times do |i|
#   REDIS.hset("Menu:id:" + (i+1).to_s,
#               {
#                 "name" => Faker::Food.dish,
#                 "quantity" => Faker::Number.number(digits: 2),
#                 "cost" => Faker::Number.within(range: 5_000...10_000),
#                 "discounted_cost" => Faker::Number.within(range: 1...5_000)
#               }
#             ) #can pass as hash or "field", value 

#   REDIS.hset("Outlet:id:" + (i+1).to_s,
#               {
#                 "cgst" => "2.5%",
#                 "sgst" => "2.5%",
#                 "delivery_fees" => Faker::Number.number(digits: 2),
#                 "packaging_fees" => Faker::Number.number(digits: 2),
#                 "platform_fees" => Faker::Number.number(digits: 1),
#               })
# end
# 

charges = ["cgst", "sgst", "packaging_fee", "delivery_fee", "platform_fee", "high_end_beverage_gst", "processed_item_gst", "common_item_gst", "no_charge"]
tags = ["high_end_beverage", "processed_item", "common_item", "exempt"]

charge_amt = {
  "cgst" => ["2.5", "%"],
  "sgst" => ["2.5", "%"],
  charges[5] => ["18", "%"],
  charges[6] => ["12", "%"],
  charges[7] => ["5", "%"],
  charges[8] => ["0", "%"],
}
charge_amt.default = []

REDIS.flushdb

Item.destroy_all
Charge.destroy_all
Outlet.destroy_all
Fee.destroy_all
Tag.destroy_all
Brand.destroy_all
ItemTagJunction.destroy_all
BrandOutletJunction.destroy_all


ActiveRecord::Base.connection.reset_pk_sequence!('items')
ActiveRecord::Base.connection.reset_pk_sequence!('charges')
ActiveRecord::Base.connection.reset_pk_sequence!('outlets')
ActiveRecord::Base.connection.reset_pk_sequence!('fees')
ActiveRecord::Base.connection.reset_pk_sequence!('tags')
ActiveRecord::Base.connection.reset_pk_sequence!('brands')


10.times do |i|

  brand = Brand.create(name: Faker::Restaurant.name)
  Item.create(name: Faker::Food.dish, quantity: Faker::Number.number(digits: 2), price: Faker::Number.within(range: 5_000...10_000),
                  discounted_cost: Faker::Number.within(range: 1...5_000), brand: brand)
  Outlet.create(name: Faker::Address.street_address)
end

charges.each do |charge_name|
  Charge.create(name: charge_name, amount: charge_amt[charge_name][0], evaluation_type: charge_amt[charge_name][1])
end

tags.each do |tag_name|
  if tag_name != "exempt"
    Tag.create(name: tag_name, charge: Charge.find_by(name: tag_name+"_gst"))
  else
    Tag.create(name:tag_name, charge: Charge.find_by(name: "no_charge"))
  end
end

#Not reliable
# 100.times do |i|
#   charges.each_with_index do |charge_name, index|
#     Fee.create(charge_id: index , outlet_id: i, amount: Faker::Number.number(digits: 2))
#   end
# end


# Outlet.find_each do |outlet|
#   outlet.brand_ids |= Brand.pluck(:id).sample(rand(1..3)) ##automatically creates new rows
# end

Brand.find_each do |brand|
  brand.outlet_ids |= Outlet.pluck(:id).sample(rand(1..3)) #just so each brand has an outlet
end

Item.find_each do |item|
  item.tag_ids |= Tag.pluck(:id).sample(rand(1..3)) #set union
end


Outlet.find_each do |outlet|
  outlet.brands.each do |brand|
    Charge.find_each do |charge|
      if charge_amt.keys.include? charge.name
        next
      end
      fee = Fee.find_or_create_by(
        outlet: outlet,
        brand: brand,
        charge: charge
      )
      fee.update!(
        amount: (Faker::Number.between(from: 10, to: 100))
      )
    end
  end
end