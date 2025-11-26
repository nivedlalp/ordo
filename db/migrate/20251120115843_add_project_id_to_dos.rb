class AddProjectIdToDos < ActiveRecord::Migration[8.1]
  def change
    add_reference :todos, :project, null: false, foreign_key: true
  end
end
