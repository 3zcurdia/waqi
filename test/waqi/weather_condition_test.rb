# frozen_string_literal: true

require 'test_helper'

class WeatherConditionTest < Minitest::Test
  def test_exists
    assert Waqi::WeatherCondition
  end

  def test_parse
    VCR.use_cassette('city_feed') do
      weather_condition = station_data.weather_condition
      assert_instance_of Waqi::WeatherCondition, weather_condition
      assert_equal 6.4, weather_condition.carbon_monoxyde
      assert_nil weather_condition.dew
      assert_equal 100, weather_condition.relative_humidity
      assert_equal 20.2, weather_condition.nitrogen_dioxide
      assert_equal 24.4, weather_condition.ozone
      assert_equal 1022, weather_condition.atmospheric_pressure
      assert_equal 54, weather_condition.pm10
      assert_equal 102, weather_condition.pm25
      assert_equal 6.1, weather_condition.sulphur_dioxide
      assert_equal 10, weather_condition.temperature
      assert_equal 0.5, weather_condition.wind
    end
  end
end
