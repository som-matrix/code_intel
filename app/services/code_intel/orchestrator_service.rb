module CodeIntel
  class OrchestratorService
    def initialize(user_prompt, chat, assistant_message)
      @user_prompt = user_prompt
      @chat = chat
      @assistant_message = assistant_message
      @client = OpenAI::Client.new(log_errors: true)
    end

    def call
      tool = decide_tool
      context = fetch_context(tool)
      answer = generate_answer(context)

      @assistant_message.update!(content: answer)
    end

    private

    def decide_tool
      response = @client.chat(
        parameters: {
          model: "gpt-5-nano",
          messages: [
            { role: "system", content: Prompts::TOOL_SELECTION },
            { role: "user", content: @user_prompt }
          ]
        }
      )

      puts "RESPONSE: #{response.dig("choices", 0, "message", "content")}"
      JSON.parse(
        response.dig("choices", 0, "message", "content")
      )["tool"]
    rescue JSON::ParserError => e
      Rails.logger.error("[CodeIntel] Tool decision parse error: #{e.message}")
      "none"
    end

    def fetch_context(tool)
      CodeIntel::Agents::FetchAgent.new(tool).call
    rescue => e
      Rails.logger.error("[CodeIntel] FetchAgent error: #{e.message}")
      {}
    end

    def generate_answer(context)
      response = @client.chat(
        parameters: {
          model: "gpt-5-nano",
          messages: [
            { role: "system", content: Prompts::ANSWER },
            { role: "system", content: "Context:\n#{context.to_json}" },
            { role: "user", content: @user_prompt }
          ]
        }
      )

      response.dig("choices", 0, "message", "content")
    end
  end
end
