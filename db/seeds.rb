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

# users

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

# user profiles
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

# characters
luffy = Character.create!(
  name: 'Monkey D. Luffy'
)

sanji = Character.create!(
  name: 'Sanji'
)
zorro = Character.create!(
  name: 'Zorro'
)

usopp = Character.create!(
  name: 'Usopp'
)

nami = Character.create!(
  name: 'Nami'
)

chopper = Character.create!(
  name: 'Chopper'
)

# watches
watch_1 = Watch.create!(
  movement:           'Mechanical',
  color:              'grey',
  description:        'Watch featuring Luffy',
  display:            'Analog',
  illuminated:        true,
  inventory_quantity: 12,
  logo_featured:      true,
  name:               'Watch 1 Name',
  price:              15.75,
  strap_type:         'Leather'
)

watch_1.figure_image.attach(io:       File.open(Rails.root.join('db/seeds/images/watch_1_image.jpg')),
                            filename: 'watch_1_image.jpg')

watch_2 = Watch.create!(
  movement:           'Quartz',
  color:              'brown',
  description:        'Watch featuring Luffy, Sanji, and Zorro',
  display:            'Digital',
  illuminated:        true,
  inventory_quantity: 7,
  logo_featured:      true,
  name:               'Watch 2 Name',
  price:              19.99,
  strap_type:         'Nylon'
)

watch_2.figure_image.attach(io:       File.open(Rails.root.join('db/seeds/images/watch_2_image.jpg')),
                            filename: 'watch_2_image.jpg')

watch_1.characters << [luffy]
watch_2.characters << [luffy, sanji, zorro]

# payment_info
payment_info1 = PaymentInfo.create!(
  card_number:     '4111111111111111',
  card_type:       'Visa',
  cvv:             123,
  expiry_date:     Date.new(2027, 12, 31),
  user_profile_id: customer_profile_1.id
)

payment_info2 = PaymentInfo.create!(
  card_number:  '5500000000000004',
  card_type:    'MasterCard',
  cvv:          456,
  expiry_date:  Date.new(2026, 6, 30),
  user_profile: customer_profile_2
)

# user address
user_address1 = Address.create!(
  address_line1:   '123 Main St',
  address_line2:   'Apt 4B',
  city:            'Springfield',
  state:           'IL',
  zip:             '62701',
  country:         'USA',
  user_profile_id: customer_profile_1.id
)

user_address2 = Address.create!(
  address_line1:   '456 Elm St',
  address_line2:   'Suite 2A',
  city:            'Shelbyville',
  state:           'IL',
  zip:             '62565',
  country:         'USA',
  user_profile_id: customer_profile_2.id
)

# billing addresses
billing_address1 = Address.create!(
  address_line1: '789 Oak St',
  address_line2: 'Unit 5C',
  city:          'Capital City',
  state:         'IL',
  zip:           '62702',
  country:       'USA',
  payment_info:  payment_info1
)

billing_address2 = Address.create!(
  address_line1: '321 Pine St',
  address_line2: 'Floor 3',
  city:          'Metropolis',
  state:         'IL',
  zip:           '62901',
  country:       'USA',
  payment_info:  payment_info2
)

# contests
contest1 = Contest.create!(
  title:       'Contest 1',
  description: "The website's very first contest!",
  start_date:  '2025-01-01 00:00:00',
  end_date:    '2025-05-31 23:59:00'
)

contest2 = Contest.create!(
  title:       'Contest 2',
  description: "The website's second contest!",
  start_date:  '2025-03-01 00:00:00',
  end_date:    '2025-07-31 23:59:00'
)
