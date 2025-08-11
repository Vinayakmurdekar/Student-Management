class CreateBlogs < ActiveRecord::Migration[8.0]
  def change
    create_table :blogs do |t|
      t.string :title
      t.text :content
      t.integer :student_id #foreign_key_here came from students

      t.timestamps
    end
  end
end
