module CodeIntel
  class Message < ApplicationRecord
    include ActionView::RecordIdentifier
    belongs_to :chat, class_name: "CodeIntel::Chat"

    after_create_commit :broadcast_append
    after_update_commit :broadcast_replace

    private

    def broadcast_append
      Turbo::StreamsChannel.broadcast_append_to(
        chat,
        target: "messages",
        partial: "code_intel/messages/message",
        locals: { message: self }
      )
    end

    def broadcast_replace
      Turbo::StreamsChannel.broadcast_replace_to(
        chat,
        target: ActionView::RecordIdentifier.dom_id(self),
        partial: "code_intel/messages/message",
        locals: { message: self }
      )
    end
  end
end
