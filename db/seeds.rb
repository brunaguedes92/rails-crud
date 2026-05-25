require "faker"

puts "Creating restaurants..."

Faker::Config.random = Random.new(1234)
Faker::UniqueGenerator.clear

20.times do
  name = Faker::Restaurant.unique.name

  Restaurant.find_or_create_by!(name: name) do |restaurant|
    restaurant.address = Faker::Address.full_address
    restaurant.rating = rand(1..5)
  end
end

puts "Created #{Restaurant.count} restaurants."
