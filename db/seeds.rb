# frozen_string_literal: true

# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

admin_user = User.create!(
  email:    'admin@email.com',
  password: 'password',
  admin:    true
)

customer_user_1 = User.create!(
  email:    'james@email.com',
  password: 'password'
)

customer_user_2 = User.create!(
  email:    'sarah@email.com',
  password: 'password'
)

customer_profile_1 = UserProfile.create!(
  first_name:   'James',
  last_name:    'Smith',
  phone_number: '901123456',
  user_id:      customer_user_1.id
)

customer_profile_2 = UserProfile.create!(
  first_name:   'Sarah',
  last_name:    'Brown',
  phone_number: '7319876543',
  user_id:      customer_user_2.id
)

luffy = Character.create!(
  name: 'Monkey D. Luffy'
)

sanji = Character.create!(
  name: 'Sanji'
)
zorro = Character.create!(
  name: 'Zorro'
)

watch_1 = Watch.create!(
  movement:           'mechanical',
  color:              'grey',
  description:        'Watch featuring Luffy',
  display:            'Digital',
  illuminated:        true,
  image_url:          'as;ldkfj',
  inventory_quantity: 12,
  logo_featured:      true,
  name:               'Watch 1 Name',
  price:              15.75,
  strap_type:         'Leather'
)

watch_2 = Watch.create!(
  movement:           'digital',
  color:              'brown',
  description:        'Watch featuring Luffy, Sanji, and Zorro',
  display:            'Digital',
  illuminated:        true,
  image_url:          'as;ldkfp',
  inventory_quantity: 7,
  logo_featured:      true,
  name:               'Watch 2 Name',
  price:              19.99,
  strap_type:         'Cloth'
)

watch_1.characters << [luffy]
watch_2.characters << [luffy, sanji, zorro]
