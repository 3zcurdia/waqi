# frozen_string_literal: true

module Waqi
  Attribution = Struct.new(:name, :url) do
    def self.parse(hash)
      new(*hash.values_at(*members))
    end
  end
end
