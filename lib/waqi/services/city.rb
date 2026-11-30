# frozen_string_literal: true

require 'uri'

module Waqi
  module Service
    class City < Base
      def initialize(name = 'here')
        super()
        @name = name
      end

      def path
        URI::RFC2396_PARSER.escape("/feed/#{@name}/")
      end
    end
  end
end
