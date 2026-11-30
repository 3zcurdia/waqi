# Waqi
[![CI](https://github.com/3zcurdia/waqi/actions/workflows/ci.yml/badge.svg)](https://github.com/3zcurdia/waqi/actions/workflows/ci.yml)

[Air Quality Open Data Platform](http://aqicn.org/api/) ruby wrapper

## Requirements

Ruby >= 4.0.0

## Installation

```ruby
gem 'waqi'
```

And then execute:

    $ bundle

Or install it yourself as:

    $ gem install waqi

## Usage

Initialize the client

```ruby
  require 'waqi'
  client = Waqi::Client.new(token: 'secret token')
```
City feed, it returns StationData

```ruby
  client.city_feed('shanghai')
```

Station feed, it returns StationData

```ruby
  client.station_feed(400)
```

Geolocalized feed, it returns StationData

```ruby
  client.geo_feed(37.774929, -122.419416)
```

Local feed, it returns the nearest StationData

```ruby
  client.local_feed
```

Feed map within bounds, it returns an array of  StationPin

```ruby
  client.map_stations(39.379436, 116.091230, 40.235643, 116.784382)
```

Search by keyword, it returns an array of StationData

```ruby
  client.search('bangalore')
```

## Error handling

API errors raise `Waqi::Error`, a subclass of `RuntimeError`:

```ruby
begin
  client.city_feed('shanghai')
rescue Waqi::Error => e
  puts e.message
end
```

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/3zcurdia/waqi
