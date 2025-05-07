class ReviewsController < ApplicationController
  before_action :set_watch, only: [:new, :create, :edit, :update, :destroy]
  before_action :set_review, only: [:edit, :update, :destroy]
  before_action :authenticate_user!
  before_action :authorize_review_owner, only: [:edit, :update, :destroy]

  def new
    @review = @watch.reviews.new
    @order = Order.find(params[:order_id]) if params[:order_id].present?
  end

  def dashboard
    @reviews = current_user.user_profile.reviews.includes(:watch)

    confirmed_orders = Order.where(user_profile_id: current_user.user_profile.id, order_status: 'confirmed')
    ordered_watches = confirmed_orders.includes(order_items: :watch).flat_map { |order| order.order_items.map(&:watch) }
    reviewed_watch_ids = @reviews.pluck(:watch_id)
    @unreviewed_watches = []

    confirmed_orders.each do |order|
      order.order_items.each do |item|
        watch = item.watch
        unless reviewed_watch_ids.include?(watch.id)
          @unreviewed_watches << { watch: watch, order: order }
        end
      end
    end
  end

  def create
    @watch = Watch.find(params[:watch_id])
    @review = @watch.reviews.new(review_params)
    @review.user_profile = current_user.user_profile
    if @review.save
      redirect_to my_reviews_path(@watch), notice: "Review added!"
    else
      flash.now[:alert] = "Failed to save review."
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @review.update(review_params)
      redirect_to my_reviews_path(@watch), notice: "Review updated!"
    else
      render :edit
    end
  end

  def destroy
    @review.destroy
    redirect_to my_reviews_path(@watch), notice: "Review deleted."
  end

  private

  def set_watch
    @watch = Watch.find(params[:watch_id])
  end

  def set_review
    @review = @watch.reviews.find(params[:id])
  end

  def review_params
    params.require(:review).permit(:rating, :comment, :order_id)
  end

  def authorize_review_owner
    redirect_to watches_path, alert: "Not authorized" unless @review.user_profile == current_user.user_profile
  end
end
