class AddDeadlineToBoards < ActiveRecord::Migration[8.1]
  def change
    add_column :boards, :deadline, :datetime
  end
end
