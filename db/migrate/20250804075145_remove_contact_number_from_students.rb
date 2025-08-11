class RemoveContactNumberFromStudents < ActiveRecord::Migration[7.0]
  def change
        remove_column :students, :contact_number, :string

  end
end
