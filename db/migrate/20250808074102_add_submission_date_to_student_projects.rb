class AddSubmissionDateToStudentProjects < ActiveRecord::Migration[8.0]
  def change
    add_column :student_projects, :submision_date, :date
  end
end
