# == Schema Information
#
# Table name: boards
#
#  id          :integer          not null, primary key
#  name        :string
#  description :text
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#  user_id     :integer
#  deadline    :datetime
#
# Indexes
#
#  index_boards_on_user_id  (user_id)
#

class Board < ApplicationRecord
    belongs_to :user
    has_many :cards, dependent: :destroy

    validates :name, presence: true
    validates :description, presence: true
    validates :deadline, presence: true
end
