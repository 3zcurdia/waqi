# frozen_string_literal: true

require 'test_helper'

class WaqiErrorTest < Minitest::Test
  def test_api_error_raises_waqi_error
    stub_request(:get, %r{api.waqi.info/feed/x/})
      .to_return(status: 200, body: '{"status":"error","data":"Invalid key"}',
                 headers: { 'Content-Type' => 'application/json' })

    error = assert_raises(Waqi::Error) { client.city_feed('x') }
    assert_includes error.message, 'Invalid key'
  end

  def test_invalid_json_raises_waqi_error
    stub_request(:get, %r{api.waqi.info/feed/x/})
      .to_return(status: 502, body: 'not json')

    assert_raises(Waqi::Error) { client.city_feed('x') }
  end

  def test_waqi_error_subclass_of_runtime_error
    assert Waqi::Error < RuntimeError
  end
end
