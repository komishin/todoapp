class CreateBoards < ActiveRecord::Migration[8.1]
  def change
    create_table :boards do |t|
      t.references :user, null: false
      t.string :name, null: false
      t.text :description, null: false
      t.datetime :deadline, null: false
      t.timestamps
    end
  end
end
