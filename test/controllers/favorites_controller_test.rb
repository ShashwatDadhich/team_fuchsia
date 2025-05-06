require "test_helper"

class FavoritesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  fixtures :users, :watches, :favorites

  def setup
    @user = users(:one)  # assumes you have a fixture for users
    @watch = watches(:one)  # assumes you have a fixture for watches
    sign_in @user
  end

  test "should get index" do
    get favorites_path
    assert_response :success
    assert_template :index
  end

  test "should create favorite" do
    other_watch = watches(:two)
    assert_difference 'Favorite.count', 1 do
      post favorites_path, params: { watch_id: other_watch.id }
    end
    assert_redirected_to watches_path
  end

  test "should not create duplicate favorite" do
    #@user.favorites.create!(watch: @watch)
    assert_no_difference 'Favorite.count' do
      post favorites_path, params: { watch_id: @watch.id }
    end
  end

  test "should destroy favorite" do
    favorite = favorites(:one)  # assumes you have a fixture for favorites
    assert_difference 'Favorite.count', -1 do
      delete favorite_path(favorite)
    end
    assert_redirected_to favorites_path
  end

  

end

