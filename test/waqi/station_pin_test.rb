# frozen_string_literal: true

require 'test_helper'

class StationPinTest < Minitest::Test
  def test_exists
    assert Waqi::StationPin
  end

  def test_parse
    VCR.use_cassette('map_bounds') do
      assert_raises(Waqi::Error) { map_data }
    end
  end
end
