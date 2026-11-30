# frozen_string_literal: true

lib = File.expand_path('lib', __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'waqi/version'

Gem::Specification.new do |spec|
  spec.name          = 'waqi'
  spec.version       = Waqi::VERSION
  spec.authors       = ['Luis Ezcurdia']
  spec.email         = ['ing.ezcurdia@gmail.com']
  spec.license       = 'MIT'
  spec.summary       = 'World Air Quality ruby wrapper'
  spec.description   = 'Air Quality Open Data Platform ruby wrapper'
  spec.homepage      = 'https://github.com/3zcurdia/waqi'

  spec.files         = Dir['lib/**/*.rb', 'LICENSE', 'README.md', 'changelog.md']
  spec.require_paths = ['lib']

  spec.required_ruby_version = '>= 4.0.0'

  spec.add_dependency 'faraday', '~> 2.0'

  spec.metadata = {
    'homepage_uri' => spec.homepage,
    'source_code_uri' => spec.homepage,
    'changelog_uri' => "#{spec.homepage}/blob/master/changelog.md",
    'rubygems_mfa_required' => 'true'
  }
end
