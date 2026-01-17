class CreateCards < ActiveRecord::Migration[8.1]
  def change
    create_table :cards do |t|
      t.string :name, null: false
      t.text :description, null: false
      t.datetime :deadline, null: false
      t.timestamps
    end
  end
end
