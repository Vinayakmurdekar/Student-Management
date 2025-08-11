class AddAttrToStudents < ActiveRecord::Migration[8.0] #Migration is created for adding attributes in students
  def change
    add_column :students, :DOB, :date
    add_column :students, :age, :integer
  end
end
