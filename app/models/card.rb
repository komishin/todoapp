# == Schema Information
#
# Table name: cards
#
#  id          :integer          not null, primary key
#  name        :string
#  description :text
#  deadline    :datetime
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#  board_id    :integer
#

class Card < ApplicationRecord
  belongs_to :board

  has_one_attached :eyecatch

  has_many :comments, dependent: :destroy

  validates :name, presence: true
  validates :description, presence: true
  validates :deadline, presence: true
end
