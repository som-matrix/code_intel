module CodeIntel
  module Tools
    class SchemaTool < BaseTool
      def initialize
        super
        @endpoint = "code_parse/api/schema".freeze
      end

      def call
        response = client.get(@endpoint)

        return {} unless response.success?

        response.body
      rescue => e
        Rails.logger.error("[CodeIntel][SchemaTool] #{e.message}")
        {}
      end
    end
  end
end
