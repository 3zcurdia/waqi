# frozen_string_literal: true

module Waqi
  City = Struct.new(:name, :geo, :url) do
    def self.parse(hash)
      new(*hash.values_at(*members))
    end
  end
end
