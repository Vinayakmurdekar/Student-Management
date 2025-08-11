class RenameSubmisionDateToSubmissionDateInStudentProjects < ActiveRecord::Migration[6.1]
  def change
    rename_column :student_projects, :submision_date, :submission_date
  end
end
