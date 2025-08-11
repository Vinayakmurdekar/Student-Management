class ChangeColumnTypeOfFnameInStudents < ActiveRecord::Migration[8.0]
  def up
    change_column :students, :fname, :text
  end

  def down
    change_column :students, :fname, :string
  end
end
