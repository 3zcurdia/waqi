# Changelog

## Unreleased

### Breaking changes
- Minimum supported Ruby version is now 4.0.0; Ruby 2.3–3.x are no longer supported.
- Upgraded Faraday from 1.x to 2.x (`~> 2.0`).
- Development dependencies upgraded to minitest 6.x, pry 0.16.x, and webmock 4.x.

### Changed
- Replaced deprecated `URI.escape` with `URI::RFC2396_PARSER.escape` in `Waqi::Service::City`.
- Updated RuboCop target Ruby version to 4.0.
- Moved development dependencies from the gemspec to the `Gemfile`.
- Added gemspec metadata (homepage, source code, changelog URIs, MFA required).
- Replaced `git ls-files` with an explicit file list in the gemspec.
- Added `Waqi::Error` (subclass of `RuntimeError`) raised for API and JSON parse errors.
- Replaced Travis CI with GitHub Actions (`.github/workflows/ci.yml`).
- Removed `.travis.yml`.

## v0.0.1..v0.0.2 

* [de87561](https://github.com/3zcurdia/waqi/commit/de875614abdfd1c01b73ae8d73b9e16be6916e1b) update version [Luis Ezcurdia](mailto:ing.ezcurdia@gmail.com)
* [ca6765c](https://github.com/3zcurdia/waqi/commit/ca6765cab08de087f8101948abdd92bf90c7dc46) update readme [Luis Ezcurdia](mailto:ing.ezcurdia@gmail.com)
* [105b7c9](https://github.com/3zcurdia/waqi/commit/105b7c9dda8cf8021b94cb83e074d43ed59889cd) station feed wrapper [Luis Ezcurdia](mailto:ing.ezcurdia@gmail.com)
* [a937425](https://github.com/3zcurdia/waqi/commit/a93742511df0d9702d7547b4c3cedb5fadf45261) specify ruby required version [Luis Ezcurdia](mailto:ing.ezcurdia@gmail.com)
* [7c2bde1](https://github.com/3zcurdia/waqi/commit/7c2bde1ddec85502edb6268221c2106f74e80ad8) minor parsing corrections [Luis Ezcurdia](mailto:ing.ezcurdia@gmail.com)
* [4e30065](https://github.com/3zcurdia/waqi/commit/4e30065aec714a5ad4c14425342d71217f040410) add usage on readme [Luis Ezcurdia](mailto:ing.ezcurdia@gmail.com)
* [c7bf946](https://github.com/3zcurdia/waqi/commit/c7bf9460cfad0ab1b56e0c43cf58ec4f9ca76a11) clearup args [Luis Ezcurdia](mailto:ing.ezcurdia@gmail.com)
* [066c736](https://github.com/3zcurdia/waqi/commit/066c736b2ffbde1442b0e79d3b6cfd67e95ce2d8) create stations service [Luis Ezcurdia](mailto:ing.ezcurdia@gmail.com)
* [8927258](https://github.com/3zcurdia/waqi/commit/89272584dec40048f33481425b11c763811971eb) Update README.md [Luis Ezcurdia](mailto:ing.ezcurdia@gmail.com)

