class AddCompletedAndPriorityToDos < ActiveRecord::Migration[8.1]
  def change
    add_column :todos, :completed, :boolean, default: false
    add_column :todos, :priority, :integer
  end
end
