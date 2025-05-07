# frozen_string_literal: true

require 'test_helper'

class FavoritesHelperTest < ActionView::TestCase
  include FavoritesHelper
  include Rails.application.routes.url_helpers

  test 'returns attached image URL when image is attached' do
    watch = Watch.create!(
      name:               'Test Watch',
      description:        'Great watch',
      inventory_quantity: 1,
      price:              99.99,
      movement:           'Quartz',
      strap_type:         'Metal',
      display:            'Analog',
      version_featured:   'Anime'
    )

    watch.figure_image.attach(
      io:           File.open(Rails.root.join('test/fixtures/files/1.jpg')),
      filename:     '1.jpg',
      content_type: 'image/jpeg'
    )

    result = watch_image(watch)
    assert_match(%r{rails/active_storage}, result)
  end

  test 'returns placeholder URL when no image is attached' do
    watch = Watch.create!(
      name:               'No Image',
      description:        'No image attached',
      inventory_quantity: 1,
      price:              49.99,
      movement:           'Quartz',
      strap_type:         'Leather',
      display:            'Digital',
      version_featured:   'Manga'
    )

    result = watch_image(watch)
    assert_equal 'https://via.placeholder.com/250', result
  end
end
