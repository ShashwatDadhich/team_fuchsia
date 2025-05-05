# frozen_string_literal: true

# == Schema Information
#
# Table name: users
#
#  id                     :bigint           not null, primary key
#  admin                  :boolean          default(FALSE)
#  email                  :string           default(""), not null
#  encrypted_password     :string           default(""), not null
#  remember_created_at    :datetime
#  reset_password_sent_at :datetime
#  reset_password_token   :string
#  created_at             :datetime         not null
#  updated_at             :datetime         not null
#
# Indexes
#
#  index_users_on_email                 (email) UNIQUE
#  index_users_on_reset_password_token  (reset_password_token) UNIQUE
#
class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_one(
    :user_profile,
    class_name:  'UserProfile',
    foreign_key: 'user_id',
    inverse_of:  :user,
    dependent:   :destroy
  )

  has_many(:favorites)
  has_many(:favorite_watches, through: :favorites, source: :watch)
  has_many(:reviews)

  after_create :create_user_profile_record

  private

  def create_user_profile_record
    create_user_profile!(first_name: '', last_name: '', phone_number: '')
  end
end
