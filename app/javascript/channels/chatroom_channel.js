import consumer from "./consumer"

document.addEventListener('turbo:load', () => {
  const messagesContainer = document.getElementById('messages')
  const chatroomId = messagesContainer?.dataset?.chatroomId

  if (!chatroomId) return

  consumer.subscriptions.create({ channel: "ChatroomChannel", chatroom_id: chatroomId }, {
    received(data) {
      const msg = document.createElement('div')
      msg.innerText = data.message
      messagesContainer.appendChild(msg)
    }
  })
})
