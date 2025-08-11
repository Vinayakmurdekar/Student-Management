class UpdateDobInStudents < ActiveRecord::Migration[8.0]
  def change
    rename_column :students, :DOB, :Birth_date
  end
end
