# frozen_string_literal: true

module Waqi
  StationPin = Struct.new(:lat, :lon, :uid, :aqi) do
    def self.parse(hash)
      new(*hash.values_at(*members))
    end
  end
end
