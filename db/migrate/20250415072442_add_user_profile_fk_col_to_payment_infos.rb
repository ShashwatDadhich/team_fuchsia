# frozen_string_literal: true

class AddUserProfileFkColToPaymentInfos < ActiveRecord::Migration[7.1]
  def change
    add_reference :payment_infos, :user_profile, foreign_key: true
  end
end
