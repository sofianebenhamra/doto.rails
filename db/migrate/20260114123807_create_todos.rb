class CreateTodos < ActiveRecord::Migration[8.1]
  def change
    create_table :todos do |t|
      t.string :name
      t.text :task

      t.timestamps
    end
  end
end
