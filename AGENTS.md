# AGENTS.md

## Project
- Ruby gem (`waqi`, v`lib/waqi/version.rb`) wrapping the WAQI/AQICN API; Ruby >= 4.0.10, Faraday `~> 2.0` (`waqi.gemspec`).
- Public API: `Waqi::Client` (`lib/waqi/client.rb`) takes `token:` and delegates to `Waqi::Service::*` classes.
- Services live under `lib/waqi/services/` in the `Waqi::Service` (singular) module; `Service::Base` builds Faraday requests to `https://api.waqi.info`, merges `token` into query params, parses JSON, and raises `Waqi::Error` on `status == "error"` or invalid JSON.
- Models live under `lib/waqi/models/` in `Waqi`; API payloads are mapped via class `.parse` methods (e.g. `StationData.parse`).

## Commands
- Install: `bundle install` (or `bin/setup`).
- Console: `bin/console` (Pry with gem loaded).
- Tests (default Rake task): `bundle exec rake` / `bundle exec rake test`.
- Single test file: `bundle exec rake test TEST=test/waqi/client_test.rb` (or `ruby -Itest test/waqi/client_test.rb`).

## Testing
- Minitest + WebMock + VCR (`test/test_helper.rb`). VCR cassettes are in `test/fixtures/`; `hook_into :webmock`.
- Tests should use `VCR.use_cassette(...)` around API calls; helper `client` uses token `'demo'`.
- No live API calls are expected in the normal test run.

## Notes
- `.rubocop.yml` inherits `.rubocop_todo.yml` (TargetRubyVersion 4.0). RuboCop is a dev dependency; run with `bundle exec rubocop`.
- Development dependencies are declared in the `Gemfile` (`group :development, :test`).
- CI is GitHub Actions (`.github/workflows/ci.yml`) running the default Rake task.
