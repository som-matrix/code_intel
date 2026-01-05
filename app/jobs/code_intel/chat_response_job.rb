module CodeIntel
  class ChatResponseJob < ApplicationJob
    queue_as :default

    def perform(chat_id, prompt)
      chat = CodeIntel::Chat.find(chat_id)

      assistant_message = chat.messages.create!(
        role: "assistant",
        content: "Thinking…"
      )

      CodeIntel::OrchestratorService
        .new(prompt, chat, assistant_message)
        .call
    end
  end
end
