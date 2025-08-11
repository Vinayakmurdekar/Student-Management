class Student < ApplicationRecord
  # 1. Presence validation for all three fields
  validates :fname, :lname, :address, presence: true

  # 2. Format validation (only allows letters and spaces)
  validates :fname, :lname, :address, format: {
    with: /\A[a-zA-Z\s]+\z/,
    message: "only allows letters and spaces"
  }

  has_many :blogs
  has_and_belongs_to_many :courses
  has_many :student_projects
  has_many :projects, through: :student_projects

  after_save :display_student_age

  def display_student_age
    if self.Birth_date.present?
      age = Date.today.year - self.Birth_date.year
      puts age
    else
      puts "Can't calculate without Birth Date"
    end
  end
end
