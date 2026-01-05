module CodeIntel
  class MessagesController < ApplicationController
    def create
      @chat = CodeIntel::Chat.find(params[:chat_id])

      @message = @chat.messages.create!(
        role: "user",
        content: message_params[:content]
      )

      CodeIntel::ChatResponseJob.perform_later(
        @chat.id,
        @message.content
      )

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @chat }
      end
    end

    private

    def message_params
      params.require(:message).permit(:content)
    end
  end
end
