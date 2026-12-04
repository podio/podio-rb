$LOAD_PATH.push File.expand_path('../lib', __FILE__)
require 'podio/version'

Gem::Specification.new do |s|
  s.name              = 'podio'
  s.version           = Podio::VERSION
  s.platform          = Gem::Platform::RUBY
  s.summary           = 'Ruby wrapper for the Podio API'
  s.description       = 'The official Ruby wrapper for the Podio API used and maintained by the Podio team'
  s.license           = 'MIT'

  s.authors           = ['Florian Munz', 'Casper Fabricius']
  s.email             = 'munz@podio.com'
  s.homepage          = 'https://github.com/podio/podio-rb'

  s.files             = `git ls-files`.split("\n")
  s.test_files        = `git ls-files -- {test,spec,features}/*`.split("\n")
  s.require_paths     = ['lib']

  s.has_rdoc          = false

  s.add_dependency('faraday', ['>= 0.8.0', '<= 1.3.0'])
  s.add_dependency('multi_json')
  s.add_dependency('base64')
  s.add_dependency('bigdecimal')
  s.add_dependency('mutex_m')

  if RUBY_VERSION < '1.9.3'
    s.add_dependency('i18n', '<= 0.6.11')
    s.add_dependency('activesupport', '~> 3.0')
    s.add_dependency('activemodel', '~> 3.0')
  else
    # ActiveSupport < 5.2 uses stdlib APIs removed on modern Ruby
    # (e.g. BigDecimal.new, Fixnum/Bignum constants) and cannot load at all
    # on Ruby 3.4; 5.2.8 is the lowest version confirmed to pass the full
    # test suite on Ruby 3.4.13, so the floor is raised only as far as
    # evidence requires rather than to the newest available release.
    s.add_dependency('activesupport', '>= 5.2')
    s.add_dependency('activemodel', '>= 5.2')
  end

  s.add_development_dependency('rake')
  s.add_development_dependency('yard')
  s.add_development_dependency('test-unit')
end
