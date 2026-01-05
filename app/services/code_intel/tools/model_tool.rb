module CodeIntel
  module Tools
    class ModelTool < BaseTool
      def initialize
        super
        @endpoint = "code_parse/api/models".freeze
      end

      def call
        response = @client.get(@endpoint)

        return {} unless response.success?

        response.body
      rescue => e
        Rails.logger.error("[CodeIntel][ModelTool] #{e.message}")
        {}
      end
    end
  end
end
