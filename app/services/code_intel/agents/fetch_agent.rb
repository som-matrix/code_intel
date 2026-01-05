module CodeIntel
  module Agents
    class FetchAgent
      def initialize(tool_name)
        @tool_name = tool_name
      end

      def call
        case @tool_name
        when "model"
        CodeIntel::Tools::ModelTool.new.call
        when "schema"
        CodeIntel::Tools::SchemaTool.new.call
        else
        {}
        end
      end
    end
  end
end
