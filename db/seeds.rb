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
admin_profile = admin_user.user_profile
admin_profile.update!(
  first_name:   'Admin',
  last_name:    'User',
  phone_number: '1234567890'
)

customer_profile_1 = customer_user_1.user_profile
customer_profile_1.update!(
  first_name:   'James',
  last_name:    'Smith',
  phone_number: '901123456'
)

customer_profile_2 = customer_user_2.user_profile
customer_profile_2.update!(
  first_name:   'Sarah',
  last_name:    'Brown',
  phone_number: '7319876543'
)

sanji = Character.create!(
  name: 'Sanji'
)
zoro = Character.create!(
  name: 'Zoro'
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

luffy = Character.create!(
  name: 'Luffy'
)

# watches
watch_1 = Watch.create!(
  movement:           'Mechanical',
  color:              'Black',
  description:        'Watch featuring Luffy',
  display:            'Analog',
  illuminated:        true,
  inventory_quantity: 12,
  logo_featured:      true,
  name:               'Legends Never Die',
  price:              15.75,
  strap_type:         'Leather',
  version_featured:   'Anime'
)
watch_1.figure_image.attach(io:       File.open(Rails.root.join('db/seeds/images/luffy_2.jpg')),
                            filename: 'luffy_2.jpg')

watch_2 = Watch.create!(
  movement:           'Quartz',
  color:              'Brown',
  description:        'Watch featuring Luffy, Sanji, and Zorro',
  display:            'Digital',
  illuminated:        true,
  inventory_quantity: 7,
  logo_featured:      true,
  name:               'Luffy’s Crew Edition',
  price:              19.99,
  strap_type:         'Metal',
  version_featured:   'Anime'
)
watch_2.figure_image.attach(io:       File.open(Rails.root.join('db/seeds/images/metal_2.jpg')),
                            filename: 'metal_2.jpg')

watch_3 = Watch.create!(
  movement:           'Automatic',
  color:              'Tan',
  description:        'Watch featuring Nami',
  display:            'Analog',
  illuminated:        false,
  inventory_quantity: 10,
  logo_featured:      true,
  name:               'Nami’s Navigator',
  price:              22.50,
  strap_type:         'Leather',
  version_featured:   'Live-Action'
)

watch_3.figure_image.attach(io:       File.open(Rails.root.join('db/seeds/images/compass.jpg')),
                            filename: 'compass.jpg')

watch_4 = Watch.create!(
  movement:           'Smart',
  color:              'Silver',
  description:        'Watch featuring Zoro',
  display:            'Digital',
  illuminated:        true,
  inventory_quantity: 5,
  logo_featured:      true,
  name:               'Zoro’s Blades',
  price:              29.95,
  strap_type:         'Leather',
  version_featured:   'Manga'
)

watch_4.figure_image.attach(io:       File.open(Rails.root.join('db/seeds/images/grey.jpg')),
                            filename: 'grey.jpg')

watch_5 = Watch.create!(
  movement:           'Quartz',
  color:              'Red',
  description:        'Watch featuring Usopp and Chopper',
  display:            'Analog',
  illuminated:        true,
  inventory_quantity: 15,
  logo_featured:      false,
  name:               'Chopper’s Adventure',
  price:              18.00,
  strap_type:         'Nylon',
  version_featured:   'Anime'
)
watch_5.figure_image.attach(io:       File.open(Rails.root.join('db/seeds/images/brown_no_logo.jpg')),
                            filename: 'brown_no_logo.jpg')

watch_6 = Watch.create!(
  movement:           'Mechanical',
  color:              'Blue',
  description:        'Special edition featuring the Straw Hat Crew',
  display:            'Analog',
  illuminated:        false,
  inventory_quantity: 8,
  logo_featured:      true,
  name:               'Straw Hat Special',
  price:              35.00,
  strap_type:         'Leather',
  version_featured:   'Live-Action'
)

watch_6.figure_image.attach(io:       File.open(Rails.root.join('db/seeds/images/brown_logo.jpg')),
                            filename: 'brown_logo.jpg')

watch_7 = Watch.create!(
  movement:           'Quartz',
  color:              'Gold',
  description:        'Luxury Watch inspired by Gol D. Roger',
  display:            'Analog',
  illuminated:        true,
  inventory_quantity: 6,
  logo_featured:      true,
  name:               'King of Pirates Edition',
  price:              59.99,
  strap_type:         'Metal',
  version_featured:   'Manga'
)

watch_7.figure_image.attach(io:       File.open(Rails.root.join('db/seeds/images/metal_2.jpg')),
                            filename: 'metal_2.jpg')

watch_8 = Watch.create!(
  movement:           'Smart',
  color:              'Black',
  description:        'Watch featuring Tony Tony Chopper',
  display:            'Digital',
  illuminated:        true,
  inventory_quantity: 12,
  logo_featured:      false,
  name:               'Chopper Tech',
  price:              24.49,
  strap_type:         'Metal',
  version_featured:   'Anime'
)
watch_8.figure_image.attach(io:       File.open(Rails.root.join('db/seeds/images/black.jpg')),
                            filename: 'black.jpg')

watch_9 = Watch.create!(
  movement:           'Mechanical',
  color:              'Green',
  description:        'Zoro-Themed Samurai Blade Edition',
  display:            'Analog',
  illuminated:        false,
  inventory_quantity: 9,
  logo_featured:      true,
  name:               'Three Swords Legacy',
  price:              33.75,
  strap_type:         'Nylon',
  version_featured:   'Anime'
)
watch_9.figure_image.attach(io:       File.open(Rails.root.join('db/seeds/images/brown_w_skull.jpg')),
                            filename: 'brown_w_skull.jpg')

watch_10 = Watch.create!(
  movement:           'Quartz',
  color:              'Light Tan',
  description:        'Playful watch for Nami fans',
  display:            'Analog',
  illuminated:        false,
  inventory_quantity: 20,
  logo_featured:      false,
  name:               'Navigator Charm',
  price:              16.99,
  strap_type:         'Leather',
  version_featured:   'Anime'
)

watch_10.figure_image.attach(io:       File.open(Rails.root.join('db/seeds/images/light_compass.jpg')),
                             filename: 'light_compass.jpg')

watch_1.characters.clear
watch_1.characters << [luffy]

watch_2.characters.clear
watch_2.characters << [luffy, sanji, zoro]

watch_3.characters.clear
watch_3.characters << [nami]

watch_4.characters.clear
watch_4.characters << [zoro]

watch_5.characters.clear
watch_5.characters << [usopp, chopper]

watch_6.characters.clear
watch_6.characters << [luffy, zoro, sanji, nami, usopp, chopper]

watch_7.characters.clear
watch_7.characters << [luffy]

watch_8.characters.clear
watch_8.characters << [chopper]

watch_9.characters.clear
watch_9.characters << [zoro]

watch_10.characters.clear
watch_10.characters << [nami]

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

# orders
order1 = Order.create!(
  user_profile:    customer_profile_1,
  order_status:    'confirmed',
  payment_info_id: payment_info1.id,
  address_id:      user_address1.id,
  order_date:      '2025-04-30',
  total_amount:    watch_2.price
)

order_item1_1 = OrderItem.create!(
  watch_id:          watch_2.id,
  price_at_purchase: watch_2.price,
  quantity:          1,
  order:             order1
)

# contests
contest1 = Contest.create!(
  title:       'Straw Hat Showdown',
  description: "Come on board and bring along all your hopes and dreams!  We are pleased to announce the very first
                  One Piece Timepiece cosplay contest!\nFor this contest, dress up as your favorite Straw Hat crew member
                  and pose with your very own One Piece Timepiece.  The winner of this contest will win a 50% off coupon
                   for their next purchase!\n\n
                   To enter, you must be 18 years of age or older and have purchased at least one One Piece Timepiece.",
  start_date:  '2025-01-01 00:00:00',
  end_date:    '2025-05-01 23:59:00'
)

contest2 = Contest.create!(
  title:       "''I'm gonna become the Pirate King!''",
  description: "Stretch out your costume skills and dress up as the Straw Hat Captain Monkey D. Luffy for a chance to win
                 30% off your next purchase!
                To enter, you must be 18 years of age or older and have purchased at least one One Piece Timepiece.",
  start_date:  '2025-03-01 00:00:00',
  end_date:    '2025-05-04 23:59:00'
)
contest3 = Contest.create!(
  title:       "''I'm going to be the world's greatest swordsman!''",
  description: "All swords on deck for this contest.  Don your best Zoro costume for a chance to win a special
                  edition watch band and a 10% off coupon on your next purchase!
                To enter, you must be 18 years of age or older and have purchased at least one One Piece Timepiece.",
  start_date:  '2025-04-20 00:00:00',
  end_date:    '2025-08-31 23:59:00'
)

# === One Sample Order ===
order_1 = Order.create!(
  user_profile: customer_profile_1,
  address:      user_address1,
  order_status: 'confirmed',
  total_amount: watch_1.price
)

OrderItem.create!(
  order:             order_1,
  watch:             watch_1,
  quantity:          1,
  price_at_purchase: watch_1.price
)

# === One Predefined Review ===
Review.find_or_create_by!(
  user_profile: customer_profile_1,
  watch:        watch_1,
  order:        order_1
) do |review|
  review.rating = 5
  review.comment = 'Absolutely loved the design and build quality!'
end

contest_submission0 = ContestSubmission.create!(
  caption:         'First Contest! Woo!',
  submission_date: '2025-04-11 10:00:00',
  contest_id:      contest1.id, # luffy
  user_profile_id: customer_profile_1.id # james
)

contest_submission0.figure_image.attach(io:       File.open(Rails.root.join('db/seeds/images/luffy-cosplay.jpg')),
                                        filename: 'luffy-cosplay.jpg')

contest_submission1 = ContestSubmission.create!(
  caption:         'Ready to bounce into action!',
  submission_date: '2025-04-30 10:00:00',
  contest_id:      contest2.id, # luffy
  user_profile_id: customer_profile_1.id # james
)
contest_submission1.figure_image.attach(io:       File.open(Rails.root.join('db/seeds/images/luffy-cosplay.jpg')),
                                        filename: 'luffy-cosplay.jpg')
contest_submission2 = ContestSubmission.create!(
  caption:         'Stretching my skills!',
  submission_date: '2025-05-1 10:00:00',
  contest_id:      contest2.id, # luffy
  user_profile_id: customer_profile_2.id # sarah
)
contest_submission2.figure_image.attach(io:       File.open(Rails.root.join('db/seeds/images/luffy-cosplay2.jpg')),
                                        filename: 'luffy-cosplay2.jpg')
