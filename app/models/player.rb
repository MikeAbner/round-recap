class Player < ApplicationRecord
  include ActiveModel::SecurePassword
  has_secure_password

  has_many :bags
  has_many :rounds
end
