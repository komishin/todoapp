class CommentsController < ApplicationController
  def new
    card = Card.find(params[:card_id])
    @comment = card.comments.build
  end

  def create
    card = Card.find(params[:card_id])
    @comment = card.comments.build(comment_params)
    @comment.user = current_user   # ここで現在ログイン中のユーザーを紐づける
    if @comment.save
      redirect_to board_card_path(card.board, card), notice: 'コメントを追加しました'
    else
      flash.now[:error] = '更新できませんでした'
      render :new, status: :unprocessable_entity
    end
  end

private
  def comment_params
    params.require(:comment).permit(:content)
  end
end
