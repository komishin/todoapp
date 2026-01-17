class User < ApplicationRecord
  has_many :boards, dependent: :destroy
  has_many :cards, through: :boards

  has_one_attached :avatar

  def has_written?(board)
    boards.exists?(id: board.id)
  end

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
end
