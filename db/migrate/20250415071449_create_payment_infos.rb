class CreatePaymentInfos < ActiveRecord::Migration[7.1]
  def change
    create_table :payment_infos do |t|
      t.string :card_number
      t.string :card_type
      t.date :expiry_date
      t.integer :cvv

      t.timestamps
    end
  end
end
