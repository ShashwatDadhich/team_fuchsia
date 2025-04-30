class ReviewsController < ApplicationController
    before_action :set_watch, only: [:new, :create, :edit, :update, :destroy]
    before_action :set_review, only: [:edit, :update, :destroy]
    before_action :authenticate_user!
  
    def new
      @review = @watch.reviews.new
    end
    
    def dashboard
        @reviews = current_user.reviews.includes(:watch)
      
        # Get all watches the user has favorited (simulating purchases)
        favorited_watches = current_user.favorites.includes(:watch).map(&:watch)
      
        # Filter out watches the user has already reviewed
        reviewed_watch_ids = @reviews.pluck(:watch_id)
        @unreviewed_watches = favorited_watches.reject { |watch| reviewed_watch_ids.include?(watch.id) }
      end
      
    def create
      @watch = Watch.find(params[:watch_id])
      @review = @watch.reviews.new(review_params)
      @review.user = current_user
      if @review.save
        redirect_to watch_path(@watch), notice: "Review added!"
      else
        flash.now[:alert] = "Failed to save review."
        render :new, status: :unprocessable_entity
      end
    end
  
    def edit; end
  
    def update
      if @review.update(review_params)
        redirect_to watch_path(@watch), notice: "Review updated!"
      else
        render :edit
      end
    end
  
    def destroy
      @review.destroy
      redirect_to watch_path(@watch), notice: "Review deleted."
    end
  
    private
  
    def set_watch
      @watch = Watch.find(params[:watch_id])
    end
  
    def set_review
      @review = @watch.reviews.find(params[:id])
    end
  
    def review_params
      params.require(:review).permit(:rating, :comment)
    end
end
  