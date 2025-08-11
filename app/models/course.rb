class Course < ApplicationRecord
  validates :name, :description, presence: :true #This makes the fields like name and description true hence need to enter the data
  has_and_belongs_to_many :students
end
