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

charges = ["cgst", "sgst", "packaging_fee", "delivery_fee", "platform_fee"]

Menu.destroy_all
Charge.destroy_all
Outlet.destroy_all
Fee.destroy_all

ActiveRecord::Base.connection.reset_pk_sequence!('menus')
ActiveRecord::Base.connection.reset_pk_sequence!('charges')
ActiveRecord::Base.connection.reset_pk_sequence!('outlets')
ActiveRecord::Base.connection.reset_pk_sequence!('fees')

100.times do
  Menu.create(name: Faker::Food.dish, quantity: Faker::Number.number(digits: 2), price: Faker::Number.within(range: 5_000...10_000),
                  discounted_cost: Faker::Number.within(range: 1...5_000))
  Outlet.create(name: Faker::Restaurant.name)
end

charges.each do |charge_name|
  Charge.create(name: charge_name)
end

#Not reliable
# 100.times do |i|
#   charges.each_with_index do |charge_name, index|
#     Fee.create(charge_id: index , outlet_id: i, amount: Faker::Number.number(digits: 2))
#   end
# end

Outlet.find_each do |outlet|
  Charge.find_each do |charge|
    Fee.create!(
      outlet: outlet,
      charge: charge,
      amount: (["cgst", "sgst"].include?(charge[:name]) ? "2.5%" : Faker::Number.between(from: 10, to: 100))
    )
  end
end
