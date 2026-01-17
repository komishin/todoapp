class CardsController < ApplicationController
  before_action :set_board, only: [ :show, :edit, :update ]
  before_action :set_card, only: [ :show, :edit, :update ]
  # before_action :authenticate_user![:new, :create, :edit, :update, :destroy]

  def index
    @board = Board.find(params[:board_id]) if params[:board_id]
    @cards = @board ? @board.cards : Card.all

    @comments = Comment.where(card_id: @cards.pluck(:id))
  end

  def show
    @comments = @card.comments
  end

  def new
    @board = Board.find(params[:board_id])
    @card = @board.cards.build
  end

  def create
    @board = Board.find(params[:board_id])
    @card = @board.cards.build(card_params)
    if @card.save
      redirect_to board_cards_path(@board), notice: '保存できたよ'
    else
      flash.now[:error] = '保存に失敗しました'
      flash.now[:alert] = @card.errors.full_messages.join(', ')
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @card.update(card_params)
      redirect_to board_card_path(@board, @card), notice: '更新できました'
    else
      flash.now[:error] = '更新できませんでした'
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    card = Card.find(params[:id])
    card.destroy!
    redirect_to board_cards_path(card.board), status: :see_other, notice: '削除に成功しました'
  end

 rescue_from ActiveRecord::RecordNotFound, with: :card_not_found

  def card_not_found
    redirect_to board_cards_path, alert: 'カードが見つかりませんでした'
  end

  private
  def card_params
    params.require(:card).permit(:name, :description, :deadline, :eyecatch)
  end

  def set_card
    @card = @board.cards.find(params[:id])
  end

  def set_board
    @board = Board.find(params[:board_id])
  end
end
