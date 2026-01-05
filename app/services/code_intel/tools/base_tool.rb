module CodeIntel
  module Tools
    class BaseTool
      attr_reader :client

      def initialize
        url = Rails.application.routes.default_url_options[:host] || "http://localhost:3000"

        @client = Faraday.new(url) do |f|
          f.headers["Content-Type"] = "application/json"
          f.response :logger unless Rails.env.test?
        end
      end
    end
  end
end
