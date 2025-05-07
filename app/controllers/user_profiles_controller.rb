# frozen_string_literal: true

class UserProfilesController < ApplicationController
  before_action :authenticate_user!
  def show
    @user = current_user
    @user_profile = @user.user_profile
    @addresses = @user_profile.addresses
    @payment_methods = @user_profile.payment_infos

    render :profile
  end

  def update
    @user = current_user
    @user_profile = @user.user_profile

    if @user_profile.update(user_profile_params)
      flash[:success] = 'Profile updated successfully.'
      redirect_to profile_url
    else
      flash[:error] = 'Failed to update profile.'
      @addresses = @user_profile.addresses
      @payment_methods = @user_profile.payment_infos
      redirect_to profile_url, status: :unprocessable_entity
    end
  end

  def destroy
    @user = current_user
    @user_profile = @user.user_profile

    return unless @user.destroy

    flash[:success] = 'User deleted successfully.'
    redirect_to root_path
    # else
    #   flash[:error] = 'Failed to delete user.'
    #   redirect_to profile_path
  end

  def new_address
    @user = current_user
    @user_profile = @user.user_profile
    @address = Address.new

    render 'new_address'
  end

  def create_address
    @user = current_user
    @user_profile = @user.user_profile
    @address = @user_profile.addresses.build(address_params)

    # this section is not needed because you are validating these fields in the model itself
    #
    # check if all required fields are present
    # required_fields = %w[address_line1 city state zip country]
    # missing_fields = required_fields.select { |f| params[:address][f].blank? }

    # if missing_fields.any?
    #   flash.now[:error] = "Missing required fields: #{missing_fields.join(', ')}"
    #   render :new_address, status: :unprocessable_entity and return
    # end

    if @address.save
      flash[:success] = 'Address created successfully.'
      redirect_to profile_path
    else
      flash[:error] = 'Failed to create address.'
      render :new_address, status: :unprocessable_entity
    end
  end

  def edit_address
    @user = current_user
    @user_profile = @user.user_profile
    @address = @user_profile.addresses.find(params[:address_id])

    render 'edit_address'
  end

  def update_address
    @user = current_user
    @user_profile = @user.user_profile
    @address = @user_profile.addresses.find(params[:address_id])

    # this section is not needed because you are validating these fields in the model itself
    #
    # check if all required fields are present
    # required_fields = %w[address_line1 city state zip country]
    # missing_fields = required_fields.select { |f| params[:address][f].blank? }

    # if missing_fields.any?
    #   flash.now[:error] = "Missing required fields: #{missing_fields.join(', ')}"
    #   render :edit_address, status: :unprocessable_entity and return
    # end

    if @address.update(address_params)
      flash[:success] = 'Address updated successfully.'
      redirect_to profile_path
    else
      flash.now[:error] = 'Failed to update address.'
      render :edit_address, status: :unprocessable_entity and return
    end
  end

  def destroy_address
    @user = current_user
    @user_profile = @user.user_profile
    @address = @user_profile.addresses.find(params[:address_id])

    return unless @address.destroy

    flash[:success] = 'Address deleted successfully.'
    redirect_to profile_path

    # This shouldn't be needed? deletes should be successful as long as we have associations set up correctly
    # else
    #   flash[:error] = 'Failed to delete address.'
    #   redirect_to profile_path
  end

  def destroy_payment_method
    @user = current_user
    @user_profile = @user.user_profile
    @payment_method = @user_profile.payment_infos.find(params[:payment_id])

    return unless @payment_method.destroy

    flash[:success] = 'Payment method deleted successfully.'
    redirect_to profile_path

    # This shouldn't be needed? deletes should be successful as long as we have associations set up correctly
    # else
    #   flash[:error] = 'Failed to delete payment method.'
    #   redirect_to profile_path
  end

  private

  def user_profile_params
    params.require(:user_profile).permit(
      :first_name,
      :last_name,
      :phone_number
    )
  end

  # Strong parameters for address
  def address_params
    params.require(:address).permit(
      :address_line1,
      :address_line2,
      :city,
      :state,
      :zip,
      :country
    )
  end
end
