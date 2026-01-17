class AddBoardIdToCards < ActiveRecord::Migration[8.1]
  def change
    add_column :cards, :board_id, :bigint
  end
end
