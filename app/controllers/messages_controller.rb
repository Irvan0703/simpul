class MessagesController < ApplicationController
  def create
    @chatroom = Chatroom.find(params[:chatroom_id])
    @message = @chatroom.messages.create(content: params[:content])

    ActionCable.server.broadcast(
      "chatroom_#{@chatroom.id}",
      {
        message: render_to_string(
          partial: "messages/message",
          locals: { message: @message }
        )
      }
    )

    head :ok
  end
end
