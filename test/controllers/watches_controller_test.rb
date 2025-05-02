# frozen_string_literal: true

require 'test_helper'

class WatchesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test 'should get home' do
    get home_url
    assert_response :success
    assert_select 'div.carousel'
  end

  test 'should get index' do
    watches_size = watches.size
    get watches_url
    assert_response :success
    assert_select 'div.watch-card', watches_size
  end

  test 'should get show' do
    watch = watches(:one)

    get watch_url(watch)

    assert_response :success
    assert_select 'h1', text: watch.name
  end

  test 'should get new' do
    admin = users(:zero)

    sign_in admin
    get new_watch_url

    assert_response :success
    assert_select 'h1', text: 'New Watch'
  end

  test 'should not get new if lack permissions' do
    user = users(:one)

    sign_in user
    get new_watch_url

    assert_response :redirect
    assert_redirected_to watches_url
    assert_not_nil flash[:error]
  end

  test 'should create watch' do
    admin = users(:zero)

    sign_in admin

    assert_difference('Watch.count', +1) do
      post watches_url, params: {
        watch: {
          name:               'new watch',
          description:        'new watch description',
          color:              'Blue',
          price:              19.99,
          inventory_quantity: 8,
          display:            'Analog',
          movement:           'Automatic',
          strap_type:         'Nylon',
          illuminated:        false,
          logo_featured:      true,
          version_featured:   'Anime',
          characters:         [characters(:one).id]
        }
      }
    end

    assert_response :redirect
    assert_redirected_to watches_url
    assert_not_nil flash[:success]
  end

  test 'should not create invalid watch' do
    admin = users(:zero)

    sign_in admin
    assert_no_difference('Watch.count') do
      post watches_url, params: {
        watch: {
          name:               '',
          description:        '',
          color:              '',
          price:              -2,
          inventory_quantity: 0,
          display:            '',
          movement:           '',
          strap_type:         '',
          illuminated:        nil,
          logo_featured:      nil,
          version_featured:   'anime',
          characters:         [characters(:one).id]
        }
      }
    end

    assert_response :unprocessable_content
    assert_select 'h1', text: 'New Watch'
    assert_not_nil flash[:error]
  end

  test 'should get edit' do
    admin = users(:zero)
    watch = watches(:one)

    sign_in admin
    get edit_watch_url(watch)

    assert_response :success
    assert_select 'h1', text: 'Edit Watch'
  end

  test 'should not get edit if lack permissions' do
    user = users(:one)
    watch = watches(:one)

    sign_in user
    get edit_watch_url(watch)

    assert_response :redirect
    assert_redirected_to watches_url
    assert_not_nil flash[:error]
  end

  test 'should update watch' do
    admin = users(:zero)
    watch = watches(:one)

    sign_in admin
    assert_no_difference('Watch.count') do
      patch watch_url(watch), params: {
        watch: {
          name:               'new watch',
          description:        'new watch description',
          color:              'Blue',
          price:              19.99,
          inventory_quantity: 8,
          display:            'Analog',
          movement:           'Automatic',
          strap_type:         'Nylon',
          illuminated:        false,
          logo_featured:      true,
          version_featured:   'Anime',
          characters:         [characters(:two).id]
        }
      }
    end

    assert_response :redirect
    assert_redirected_to watch_url(watch)
    assert_not_nil flash[:success]
  end

  test 'should not update invalid watch' do
    admin = users(:zero)
    watch = watches(:one)

    sign_in admin
    assert_no_difference('Watch.count') do
      patch watch_url(watch), params: {
        watch: {
          name:               '',
          description:        '',
          color:              '',
          price:              -2,
          inventory_quantity: 0,
          display:            '',
          movement:           '',
          strap_type:         '',
          illuminated:        nil,
          logo_featured:      nil,
          version_featured:   'anime',
          characters:         ['', '']
        }
      }
    end

    assert_response :unprocessable_content
    assert_select 'h1', text: 'Edit Watch'
    assert_not_nil flash[:error]
  end

  test 'should update watch inventory' do
    admin = users(:zero)
    watch = watches(:one)

    sign_in admin
    assert_no_difference('Watch.count') do
      patch watch_url(watch), params: {
        watch: {
          inventory_quantity: 10
        }
      }
    end
  end

  test 'should not update invalid watch inventory' do
    admin = users(:zero)
    watch = watches(:one)

    sign_in admin
    assert_no_difference('Watch.count') do
      patch watch_url(watch), params: {
        watch: {
          inventory_quantity: -12
        }
      }
    end

    assert_response :unprocessable_content
    assert_not_nil flash[:error]
  end

  test 'should destroy watch' do
    admin = users(:zero)
    watch = watches(:one)

    sign_in admin

    assert_difference('Watch.count', -1) do
      delete watch_url(watch)
    end
    assert_response :redirect
    assert_redirected_to watches_url
    assert_not_nil flash[:success]
  end

  test 'should not destroy watch if lack permissions' do
    user = users(:one)
    watch = watches(:one)

    sign_in user

    assert_no_difference('Watch.count') do
      delete watch_url(watch)
    end
    assert_response :redirect
    assert_redirected_to watches_url
    assert_not_nil flash[:error]
  end
end
