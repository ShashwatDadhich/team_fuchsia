# frozen_string_literal: true

class AddPaymentInfoFkColToAddress < ActiveRecord::Migration[7.1]
  def change
    add_reference :addresses, :payment_info, foreign_key: true
  end
end
