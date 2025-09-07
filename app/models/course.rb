class Course < ApplicationRecord
  has_many :tee_ratings
  has_many :holes
  has_many :rounds
end
