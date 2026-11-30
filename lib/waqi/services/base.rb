# frozen_string_literal: true

require 'faraday'
require 'json'
module Waqi
  module Service
    class Base
      BASE_URL = 'https://api.waqi.info'

      def initialize(params = {})
        @connection = Faraday.new(url: BASE_URL)
        @params = params
      end

      def get(options = {})
        parse(@connection.get(path, @params.merge(options)))
      end

      def path
        raise NotImplementedError, 'path has not been defined'
      end

      private

      def parse(response)
        parsed_response = JSON.parse(response.body, symbolize_names: true)
        raise Waqi::Error, "API Error: #{parsed_response[:data]}" if parsed_response[:status] == 'error'

        parsed_response[:data]
      rescue JSON::ParserError
        raise Waqi::Error, "Invalid JSON response (HTTP #{response.status})"
      end
    end
  end
end
