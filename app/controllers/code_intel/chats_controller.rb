module CodeIntel
  class ChatsController < ApplicationController
    before_action :set_chat, only: :show

    def index
      @chats = CodeIntel::Chat.order(created_at: :desc)
    end

    def new
      @chat = CodeIntel::Chat.new
    end

    def create
      derived_title = derive_title_from(chat_prompt)
      @chat = CodeIntel::Chat.create!(title: derived_title)

      CodeIntel::ChatResponseJob.perform_later(@chat.id, chat_prompt)
      redirect_to @chat
    end

    def show
      @message = @chat.messages.build
    end

    private

    def set_chat
      @chat = CodeIntel::Chat.find(params[:id])
    end

    def chat_prompt
      params[:chat][:prompt]
    end

    def derive_title_from(prompt)
      prompt.to_s.truncate(40)
    end
  end
end
