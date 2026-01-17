# == Schema Information
#
# Table name: comments
#
#  id         :integer          not null, primary key
#  card_id    :integer          not null
#  content    :text             not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  user_id    :integer
#
# Indexes
#
#  index_comments_on_card_id  (card_id)
#  index_comments_on_user_id  (user_id)
#

class Comment < ApplicationRecord
    belongs_to :card

    belongs_to :user

    validates :content, presence: true
end
