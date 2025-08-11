# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
#   


#
students = [
  {
    fname: "Ravi",
    lname: "Patil",
    email: "ravi@example.com",
    address: "Pune",
    contact_number: "1234567890",
    Birth_date: Date.new(2000, 5, 15)
  },
  {
    fname: "Sita",
    lname: "Deshmukh",
    email: "sita@example.com",
    address: "Mumbai",
    contact_number: "9876543210",
    Birth_date: Date.new(1999, 11, 23)
  },
  {
    fname: "Amit",
    lname: "Kumar",
    email: "amit@example.com",
    address: "Nagpur",
    contact_number: "9988776655",
    Birth_date: Date.new(2001, 2, 10)
  },
  {
    fname: "Priya",
    lname: "Sharma",
    email: "priya@example.com",
    address: "Nashik",
    contact_number: "9123456780",
    Birth_date: Date.new(2002, 7, 30)
  },
  {
    fname: "Rahul",
    lname: "Verma",
    email: "rahul@example.com",
    address: "Aurangabad",
    contact_number: "9876501234",
    Birth_date: Date.new(1998, 3, 5)
  }
]

Student.create!(students)

Student.all.each do|student|
  student.blogs.create(title: "Dummy Blog 1 for students #{student.id}", content: "Pending 1")
  student.blogs.create(title: "Dummy Blog 2 for students #{student.id}", content: "Pending 2")

end
