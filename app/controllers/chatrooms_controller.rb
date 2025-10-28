class ChatroomsController < ApplicationController
  def index
    @chatrooms = Chatroom.all
  end

  def show
    @chatroom = Chatroom.find(params[:id])
    @messages = @chatroom.messages
  end

  def create
    @chatroom = Chatroom.new(name: params[:name])
    if @chatroom.save
      redirect_to @chatroom
    else
      render :index
    end
  end
end
