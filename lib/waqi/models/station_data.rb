# frozen_string_literal: true

require 'date'

module Waqi
  class StationData
    attr_reader :aqi, :idx, :uid, :station, :dominant_pollution, :weather_condition, :timestamp

    def self.parse(data)
      weather_condition = data[:iaqi] ? WeatherCondition.new(data[:iaqi]) : nil
      station = Station.parse(data[:station] || data)
      new(
        aqi: data[:aqi],
        idx: data[:idx],
        uid: data[:uid],
        dominant_pollution: data[:dominentpol],
        station: station,
        weather_condition: weather_condition,
        timestamp: parse_time(data[:time])
      )
    end

    def self.parse_time(time_data)
      DateTime.parse("#{time_data[:s] || time_data[:stime]}#{time_data[:tz]}")
    rescue StandardError
      nil
    end

    def initialize(args = {})
      @aqi = args[:aqi]
      @idx = args[:idx]
      @uid = args[:uid]
      @station = args[:station]
      @dominant_pollution = args[:dominant_pollution]
      @weather_condition = args[:weather_condition]
      @timestamp = args[:timestamp]
    end
  end
end
