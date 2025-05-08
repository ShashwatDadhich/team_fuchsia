require "test_helper"

class ReviewsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  fixtures :users, :watches, :orders, :reviews, :user_profiles, :order_items

  def setup
    @user = users(:one)
    @user_profile = user_profiles(:one)
    sign_in @user
    @watch = watches(:one)
    @order = orders(:one)
    @review = reviews(:one)
  end

  test "should get new" do
    get new_watch_review_path(@watch, order_id: @order.id)
    assert_response :success
    assert_template :new
    assert assigns(:order) # ensure branch for line 8 is tested
  end

  test "should create review" do
    assert_difference('Review.count', 1) do
      post watch_reviews_path(@watch), params: {
        review: {
          rating: 4,
          comment: "Nice one!",
          order_id: @order.id
        }
      }
    end
    assert_redirected_to my_reviews_path(@watch)
  end

  test "should not create review with invalid params" do
    assert_no_difference('Review.count') do
      post watch_reviews_path(@watch), params: {
        review: {
          rating: nil,
          comment: "Bad",
          order_id: @order.id
        }
      }
    end
    assert_response :unprocessable_entity
  end

  test "should get edit" do
    get edit_watch_review_path(@watch, @review)
    assert_response :success
  end

  test "should update review" do
    patch watch_review_path(@watch, @review), params: {
      review: { comment: "Updated comment", rating: 5 }
    }
    assert_redirected_to my_reviews_path(@watch)
    @review.reload
    assert_equal "Updated comment", @review.comment
  end

  test "should not update review with invalid params" do
    patch watch_review_path(@watch, @review), params: {
      review: { comment: "", rating: nil }
    }
    assert_response :success
    assert_template :edit
  end

  test "should destroy review" do
    assert_difference("Review.count", -1) do
      delete watch_review_path(@watch, @review)
    end
    assert_redirected_to my_reviews_path(@watch)
  end

  test "should get dashboard" do
    get my_reviews_path
    assert_response :success
    assert assigns(:reviews)
    assert assigns(:unreviewed_watches)
  end

  test "dashboard includes unreviewed watches" do
    # Ensure no review exists for this watch by this user
    @review.destroy
  
    # Ensure the order is confirmed (needed by dashboard logic)
    @order.update!(order_status: "confirmed", user_profile_id: @user.user_profile.id)
  
    get my_reviews_path
    unreviewed = assigns(:unreviewed_watches).map { |h| h[:watch] }
  
    assert_includes unreviewed, @watch
  end
  
  test "should not allow editing others' review" do
    other_user = users(:two)
    sign_in other_user
    get edit_watch_review_path(@watch, @review)
    assert_redirected_to watches_path
    assert_equal "Not authorized", flash[:alert]
  end
  
  test "should get new without order_id param" do
    get new_watch_review_path(@watch)
    assert_response :success
    assert_template :new
    assert_nil assigns(:order)
  end
  
  test "should get new with order_id again to cover both branches equally" do
    get new_watch_review_path(@watch, order_id: @order.id)
    assert_response :success
    assert assigns(:order)
  end
  
  
end
